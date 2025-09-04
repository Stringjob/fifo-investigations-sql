USE [Engineering]
GO

/****** Object:  StoredProcedure [Warehouse].[sp_FIFOScan_AddItem]    Script Date: 04/09/2025 10:14:46 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



ALTER   PROCEDURE [Warehouse].[sp_FIFOScan_AddItem]
@ScanSessionID BIGINT,
@BoxId NVARCHAR(64)
AS
BEGIN
SET NOCOUNT ON;
IF NOT EXISTS (SELECT 1 FROM Warehouse.TblFIFOScanSessionItems WHERE ScanSessionID=@ScanSessionID AND BoxId=@BoxId)
BEGIN
INSERT INTO Warehouse.TblFIFOScanSessionItems(ScanSessionID, BoxId) VALUES(@ScanSessionID, @BoxId);
END
END

GO

