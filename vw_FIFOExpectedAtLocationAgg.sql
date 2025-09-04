USE [Engineering]
GO

/****** Object:  View [Warehouse].[vw_FIFOExpectedAtLocationAgg]    Script Date: 04/09/2025 13:10:07 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


/* Expected (aggregated) — joins PartsAndVendors.PN to get kb_roq (box size) */
CREATE   VIEW [Warehouse].[vw_FIFOExpectedAtLocationAgg] AS
SELECT
f.Location,
f.sub_location,
f.Stock_Code,
f.Date_Code,
f.Version,
SUM(CAST(f.Qty AS DECIMAL(18,3))) AS QtyTotal,
pn.kb_roq AS BoxSize,
CASE WHEN pn.kb_roq IS NULL OR pn.kb_roq = 0 THEN NULL
ELSE SUM(CAST(f.Qty AS DECIMAL(18,3))) / pn.kb_roq
END AS EstBoxCountDecimal,
CASE WHEN pn.kb_roq IS NULL OR pn.kb_roq = 0 THEN NULL
ELSE CEILING(SUM(CAST(f.Qty AS DECIMAL(18,3))) / pn.kb_roq)
END AS EstBoxCountWhole
FROM Warehouse.TblStockFIFO f
LEFT JOIN PartsAndVendors.PN pn ON pn.PNPartNumber COLLATE DATABASE_DEFAULT = f.Stock_Code COLLATE DATABASE_DEFAULT -- adjust join as needed
GROUP BY f.Location, f.SUB_LOCATION, f.Stock_Code, f.DATE_CODE, f.Version, pn.kb_roq;

GO

