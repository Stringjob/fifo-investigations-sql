USE [Engineering]
GO

/****** Object:  StoredProcedure [Warehouse].[sp_FIFOScan_Start]    Script Date: 04/09/2025 10:16:14 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER   PROCEDURE [Warehouse].[sp_FIFOScan_Start]
  @InvestigationID BIGINT,
  @User           VARCHAR(128)
AS
BEGIN
  SET NOCOUNT ON;

  DECLARE @Location VARCHAR(10), @SubLocation INT;
  SELECT @Location = Location, @SubLocation = SubLocation
  FROM Warehouse.TblFifoInvestigations
  WHERE InvestigationID = @InvestigationID;

  IF @Location IS NULL
    RAISERROR('Investigation not found.', 16, 1);

  INSERT INTO Warehouse.TblFIFOScanSessions (InvestigationID, Location, SubLocation, StartedBy)
  VALUES (@InvestigationID, @Location, @SubLocation, @User);

  DECLARE @ScanSessionID BIGINT = SCOPE_IDENTITY();

  INSERT INTO Warehouse.TblFIFOInvestigationEvents (InvestigationID, EventType, EventData, CreatedBy)
  VALUES (
    @InvestigationID,
    'ScanStart',
    (SELECT @ScanSessionID AS scanSessionId, @Location AS location, @SubLocation AS subLocation
     FOR JSON PATH, WITHOUT_ARRAY_WRAPPER),
    @User
  );

  SELECT @ScanSessionID AS ScanSessionID, @Location AS Location, @SubLocation AS SubLocation;
END
GO

