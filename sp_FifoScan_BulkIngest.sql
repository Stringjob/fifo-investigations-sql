USE [Engineering]
GO

/****** Object:  StoredProcedure [Warehouse].[sp_FifoScan_BulkIngest]    Script Date: 04/09/2025 10:16:04 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER   PROCEDURE [Warehouse].[sp_FifoScan_BulkIngest]
  @ScanSessionID BIGINT,
  @ScansJson     NVARCHAR(MAX)  -- [{"seqNo":1,"stockCode":"ABC","dateCode":20250705,"qty":5,"version":"V1"}, ...]
AS
BEGIN
  SET NOCOUNT ON;

  ;WITH j AS (
    SELECT
      seqNo,
      stockCode,
      dateCode,
      version,
      qty
    FROM OPENJSON(@ScansJson)
    WITH (
      seqNo     INT          '$.seqNo',
      stockCode VARCHAR(29)  '$.stockCode',
      dateCode  INT          '$.dateCode',
      version   VARCHAR(10)  '$.version',
      qty       INT          '$.qty'
    )
  )
  INSERT INTO Warehouse.TblFifoScanSessionScans
    (ScanSessionID, SeqNo, StockCode, DateCode, Version, Qty)
  SELECT
    @ScanSessionID, j.seqNo, j.stockCode, j.dateCode, j.version, j.qty
  FROM j
  WHERE NOT EXISTS (
    SELECT 1
    FROM Warehouse.TblFifoScanSessionScans x
    WHERE x.ScanSessionID = @ScanSessionID
      AND x.SeqNo        = j.seqNo
  );
END
GO

