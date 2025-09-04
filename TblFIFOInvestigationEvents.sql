USE [Engineering]
GO

/****** Object:  Table [Warehouse].[TblFIFOInvestigationEvents]    Script Date: 04/09/2025 10:29:22 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [Warehouse].[TblFIFOInvestigationEvents](
	[EventID] [bigint] IDENTITY(1,1) NOT NULL,
	[InvestigationID] [bigint] NOT NULL,
	[EventType] [varchar](32) NOT NULL,
	[EventData] [nvarchar](max) NULL,
	[CreatedBy] [nvarchar](128) NOT NULL,
	[CreatedAt] [datetime2](3) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[EventID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [Warehouse].[TblFIFOInvestigationEvents] ADD  CONSTRAINT [DF_TblFIFOInvestigationEvents_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO

ALTER TABLE [Warehouse].[TblFIFOInvestigationEvents]  WITH CHECK ADD  CONSTRAINT [FK_TblFIFOInvestigationEvents_Investigation] FOREIGN KEY([InvestigationID])
REFERENCES [Warehouse].[TblFifoInvestigations] ([InvestigationID])
ON DELETE CASCADE
GO

ALTER TABLE [Warehouse].[TblFIFOInvestigationEvents] CHECK CONSTRAINT [FK_TblFIFOInvestigationEvents_Investigation]
GO

