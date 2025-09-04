USE [Engineering]
GO

/****** Object:  StoredProcedure [Warehouse].[sp_FIFOInvestigations_GetOne]    Script Date: 04/09/2025 13:11:01 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER   PROCEDURE [Warehouse].[sp_FIFOInvestigations_GetOne]
  @InvestigationID BIGINT
AS
BEGIN
  SET NOCOUNT ON;
  SELECT *
  FROM Warehouse.TblFifoInvestigations
  WHERE InvestigationID = @InvestigationID;

  -- Optional: include latest events for the timeline (2nd resultset)
  SELECT TOP (200)
         EventID, EventType, CreatedBy, CreatedAt, EventData
  FROM Warehouse.TblFIFOInvestigationEvents
  WHERE InvestigationID = @InvestigationID
  ORDER BY CreatedAt DESC;
END
GO

