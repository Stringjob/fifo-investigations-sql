USE [Engineering]
GO

/****** Object:  StoredProcedure [Warehouse].[sp_FIFOInvestigation_AddFeedback]    Script Date: 04/09/2025 10:14:20 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



ALTER   PROCEDURE [Warehouse].[sp_FIFOInvestigation_AddFeedback]
@InvestigationID BIGINT,
@Found BIT,
@WhereFound NVARCHAR(100) = NULL,
@Moved BIT = NULL,
@Comments NVARCHAR(MAX) = NULL,
@User NVARCHAR(128)
AS
BEGIN
SET NOCOUNT ON;
INSERT INTO Warehouse.TblFIFOInvestigationEvents(InvestigationID, EventType, EventData, CreatedBy)
VALUES(@InvestigationID, 'Feedback',
JSON_OBJECT('found': @Found, 'whereFound': @WhereFound, 'moved': @Moved, 'comments': @Comments),
@User);


UPDATE Warehouse.TblFIFOInvestigations
SET Status = CASE WHEN @Found = 1 AND (@Moved = 1 OR @WhereFound IS NULL OR @WhereFound = 'Same location')
THEN 'Resolved' ELSE 'InProgress' END,
UpdatedAt = SYSUTCDATETIME()
WHERE InvestigationID = @InvestigationID;
END

GO

