USE [Engineering]
GO

/****** Object:  View [Warehouse].[vw_FifoScanSessionAgg]    Script Date: 04/09/2025 13:10:28 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


/* Scanned (aggregated) */
CREATE   VIEW [Warehouse].[vw_FifoScanSessionAgg] AS
SELECT
s.ScanSessionID,
ss.location,
ss.sublocation,
s.StockCode,
s.DateCode,
s.Version,
SUM(CAST(s.Qty AS DECIMAL(18,3))) AS QtyTotal,
pn.kb_roq AS BoxSize,
CASE WHEN pn.kb_roq IS NULL OR pn.kb_roq = 0 THEN NULL
ELSE SUM(CAST(s.Qty AS DECIMAL(18,3))) / pn.kb_roq
END AS EstBoxCountDecimal,
CASE WHEN pn.kb_roq IS NULL OR pn.kb_roq = 0 THEN NULL
ELSE CEILING(SUM(CAST(s.Qty AS DECIMAL(18,3))) / pn.kb_roq)
END AS EstBoxCountWhole
FROM Warehouse.TblFifoScanSessionScans s
JOIN Warehouse.TblFIFOScanSessions ss ON ss.ScanSessionID = s.ScanSessionID
LEFT JOIN PartsAndVendors.PN pn ON pn.PNPartNumber COLLATE DATABASE_DEFAULT = s.StockCode COLLATE DATABASE_DEFAULT
GROUP BY s.ScanSessionID, ss.Location, ss.SubLocation, s.StockCode, s.DateCode, s.Version, pn.kb_roq;
GO

