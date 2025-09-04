USE [Engineering]
GO

/****** Object:  StoredProcedure [Warehouse].[sp_FifoScan_Submit]    Script Date: 04/09/2025 10:16:25 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER   PROCEDURE [Warehouse].[sp_FifoScan_Submit]
  @ScanSessionID BIGINT,
  @User          VARCHAR(128)
AS
BEGIN
  SET NOCOUNT ON;

  UPDATE Warehouse.TblFIFOScanSessions
     SET IsSubmitted = 1, SubmittedAt = SYSUTCDATETIME(), SubmittedBy = @User
   WHERE ScanSessionID = @ScanSessionID;

  DECLARE @InvestigationID BIGINT, @Location VARCHAR(10), @SubLocation INT;
  SELECT @InvestigationID=InvestigationID, @Location=Location, @SubLocation=SubLocation
  FROM Warehouse.TblFIFOScanSessions WHERE ScanSessionID=@ScanSessionID;

  INSERT INTO Warehouse.TblFIFOInvestigationEvents (InvestigationID, EventType, EventData, CreatedBy)
  VALUES (
    @InvestigationID,
    'ScanSubmit',
    (SELECT
       @ScanSessionID AS scanSessionId,
       @Location AS location,
       @SubLocation AS subLocation,
       (SELECT COUNT(*) FROM Warehouse.TblFifoScanSessionScans WHERE ScanSessionID = @ScanSessionID) AS scanRows,
       (SELECT SUM(CAST(Qty AS DECIMAL(18,3))) FROM Warehouse.TblFifoScanSessionScans WHERE ScanSessionID = @ScanSessionID) AS qtyTotal
     FOR JSON PATH, WITHOUT_ARRAY_WRAPPER),
    @User
  );
END
GO

