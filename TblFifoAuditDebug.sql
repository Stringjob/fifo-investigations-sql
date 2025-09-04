USE [Engineering]
GO

/****** Object:  Table [Warehouse].[TblFifoAuditDebug]    Script Date: 04/09/2025 10:29:11 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [Warehouse].[TblFifoAuditDebug](
	[DebugID] [bigint] IDENTITY(1,1) NOT NULL,
	[LoggedAt] [datetime2](0) NOT NULL,
	[AuthCodeID] [bigint] NULL,
	[Reason] [nvarchar](200) NULL,
	[Description] [nvarchar](max) NULL,
	[FromCsv] [nvarchar](400) NULL,
	[ToCsv] [nvarchar](400) NULL,
	[FromStockCode] [varchar](29) NULL,
	[FromDateCode] [int] NULL,
	[FromQty] [int] NULL,
	[FromVersion] [varchar](10) NULL,
	[ToStockCode] [varchar](29) NULL,
	[ToDateCode] [int] NULL,
	[ToQty] [int] NULL,
	[ToVersion] [varchar](10) NULL,
	[PickMatched] [bit] NULL,
	[PickIDList] [nvarchar](400) NULL,
	[Notes] [nvarchar](400) NULL,
PRIMARY KEY CLUSTERED 
(
	[DebugID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [Warehouse].[TblFifoAuditDebug] ADD  DEFAULT (sysdatetime()) FOR [LoggedAt]
GO

