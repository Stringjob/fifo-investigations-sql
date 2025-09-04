USE [Engineering]
GO

/****** Object:  Table [Warehouse].[TblFifoInvestigations]    Script Date: 04/09/2025 10:28:55 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [Warehouse].[TblFifoInvestigations](
	[InvestigationID] [bigint] IDENTITY(1,1) NOT NULL,
	[LoggedAt] [datetime2](0) NOT NULL,
	[LabelEventID] [bigint] NULL,
	[PickID] [bigint] NULL,
	[StockCode] [varchar](29) NOT NULL,
	[Location] [varchar](10) NOT NULL,
	[SubLocation] [int] NOT NULL,
	[PrintedFrom_DateCode] [int] NOT NULL,
	[PrintedFrom_Version] [varchar](10) NOT NULL,
	[PrintedFrom_Qty] [int] NULL,
	[PrintedBy] [varchar](100) NULL,
	[ExpectedDateCode] [int] NULL,
	[ExpectedVersion] [varchar](10) NULL,
	[ExpectedQty] [int] NULL,
	[MissingInLocation] [bit] NULL,
	[Status] [tinyint] NOT NULL,
	[InvestigationNotes] [nvarchar](max) NULL,
	[Investigator] [varchar](100) NULL,
	[InvestigationResult] [varchar](50) NULL,
	[CompletedAt] [datetime2](0) NULL,
	[PrintedTo_StockCode] [varchar](29) NULL,
	[PrintedTo_DateCode] [int] NULL,
	[PrintedTo_Version] [varchar](10) NULL,
	[PrintedTo_Qty] [int] NULL,
	[UpdatedAt] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[InvestigationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [Warehouse].[TblFifoInvestigations] ADD  DEFAULT (sysdatetime()) FOR [LoggedAt]
GO

ALTER TABLE [Warehouse].[TblFifoInvestigations] ADD  DEFAULT ((0)) FOR [Status]
GO


