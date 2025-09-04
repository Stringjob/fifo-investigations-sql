USE [Engineering]
GO

/****** Object:  StoredProcedure [Warehouse].[sp_FIFO_ReconcileFromScan]    Script Date: 04/09/2025 09:49:33 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER   PROCEDURE [Warehouse].[sp_FIFO_ReconcileFromScan]
  @ScanSessionID BIGINT,
  @User          VARCHAR(128)
AS
BEGIN
  SET NOCOUNT ON;

  DECLARE @InvestigationID BIGINT, @Location VARCHAR(10), @SubLocation INT;
  SELECT @InvestigationID=InvestigationID, @Location=Location, @SubLocation=SubLocation
  FROM Warehouse.TblFIFOScanSessions WHERE ScanSessionID=@ScanSessionID;

  IF @InvestigationID IS NULL
    RAISERROR('Scan session not found.', 16, 1);

  IF OBJECT_ID('tempdb..#expected') IS NOT NULL DROP TABLE #expected;
  IF OBJECT_ID('tempdb..#scanned')  IS NOT NULL DROP TABLE #scanned;
  IF OBJECT_ID('tempdb..#delta')    IS NOT NULL DROP TABLE #delta;

  SELECT Stock_Code, Date_Code, Version,
         CAST(QtyTotal AS DECIMAL(18,3)) AS QtyTotal,
         BoxSize, EstBoxCountDecimal, EstBoxCountWhole
  INTO #expected
  FROM Warehouse.vw_FIFOExpectedAtLocationAgg
  WHERE Location=@Location AND Sub_Location=@SubLocation;

  SELECT StockCode, DateCode, Version,
         CAST(QtyTotal AS DECIMAL(18,3)) AS QtyTotal,
         BoxSize, EstBoxCountDecimal, EstBoxCountWhole
  INTO #scanned
  FROM Warehouse.vw_FifoScanSessionAgg
  WHERE ScanSessionID=@ScanSessionID;

  SELECT
    COALESCE(e.StockCode, s.StockCode) AS StockCode,
    COALESCE(e.DateCode,  s.DateCode)  AS DateCode,
    COALESCE(e.Version,   s.Version)   AS Version,
    ISNULL(e.QtyTotal, 0)              AS ExpectedQty,
    ISNULL(s.QtyTotal, 0)              AS ScannedQty,
    ISNULL(s.QtyTotal, 0) - ISNULL(e.QtyTotal, 0) AS QtyDelta,
    ISNULL(e.BoxSize, s.BoxSize)       AS BoxSize
  INTO #delta
  FROM #expected e
  FULL JOIN #scanned s
    ON e.StockCode = s.StockCode
   AND e.DateCode  = s.DateCode
   AND e.Version   = s.Version;

  BEGIN TRY
    BEGIN TRAN;

    DECLARE @StockCode VARCHAR(29), @DateCode INT, @Version VARCHAR(10), @QtyDelta DECIMAL(18,3);
    DECLARE c CURSOR LOCAL FAST_FORWARD FOR
      SELECT StockCode, DateCode, Version, QtyDelta FROM #delta WHERE QtyDelta <> 0;

    OPEN c; FETCH NEXT FROM c INTO @StockCode, @DateCode, @Version, @QtyDelta;
    WHILE @@FETCH_STATUS = 0
    BEGIN
      IF @QtyDelta > 0
      BEGIN
         EXEC Warehouse.sp_StockMovement_WHM_001  @StockCode, @Location, @SubLocation, @User, @QtyDelta, 1, 'FIFO Reconciliation IN', @DateCode, @Version, 0, 0
      END
      ELSE
      BEGIN
         EXEC Warehouse.sp_StockMovement_WHM_001  @StockCode, @Location, @SubLocation, @User, @QtyDelta, 0, 'FIFO Reconciliation OUT', @DateCode, @Version, 0, 0
      END
      FETCH NEXT FROM c INTO @StockCode, @DateCode, @Version, @QtyDelta;
    END
    CLOSE c; DEALLOCATE c;

    INSERT INTO Warehouse.TblFIFOInvestigationEvents (InvestigationID, EventType, EventData, CreatedBy)
    VALUES (
      @InvestigationID, 'Reconcile',
      (SELECT @Location AS location, @SubLocation AS subLocation, (SELECT * FROM #delta FOR JSON AUTO) AS deltas
       FOR JSON PATH, WITHOUT_ARRAY_WRAPPER),
      @User
    );

    UPDATE Warehouse.TblFifoInvestigations
      SET Status = 2, CompletedAt = SYSUTCDATETIME()  -- 2=Resolved
    WHERE InvestigationID = @InvestigationID;

    COMMIT TRAN;
  END TRY
  BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    INSERT INTO Warehouse.TblFIFOInvestigationEvents(InvestigationID, EventType, EventData, CreatedBy)
    VALUES(@InvestigationID, 'Reconcile', JSON_OBJECT('error':ERROR_MESSAGE(),'location':@Location,'subLocation':@SubLocation), @User);
    ;THROW;
  END CATCH
END
GO

