USE [Engineering]
GO

/****** Object:  StoredProcedure [Warehouse].[sp_FIFOInvestigations_GetList]    Script Date: 04/09/2025 10:14:31 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER   PROCEDURE [Warehouse].[sp_FIFOInvestigations_GetList]
@StatusCsv NVARCHAR(200) = NULL,
@Location NVARCHAR(50) = NULL,
@StockCode NVARCHAR(50) = NULL,
@Search NVARCHAR(100) = NULL
AS
BEGIN
SET NOCOUNT ON;
-- Parse @StatusCsv to table-valued param or STRING_SPLIT
SELECT *
FROM Warehouse.vw_FIFOInvestigationList
WHERE (@Location IS NULL OR Location = @Location)
AND (@StockCode IS NULL OR StockCode = @StockCode)
AND (@Search IS NULL OR (StockCode LIKE '%' + @Search + '%' OR Location LIKE '%' + @Search + '%'))
AND (@StatusCsv IS NULL OR Status IN (SELECT value FROM STRING_SPLIT(@StatusCsv, ',')))
ORDER BY Priority, CreatedAt DESC;
END

GO

