USE [Engineering]
GO

/****** Object:  Table [Warehouse].[TblFIFOScanSessions]    Script Date: 04/09/2025 10:29:33 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [Warehouse].[TblFIFOScanSessions](
	[ScanSessionID] [bigint] IDENTITY(1,1) NOT NULL,
	[InvestigationID] [bigint] NOT NULL,
	[Location] [nvarchar](50) NOT NULL,
	[StartedBy] [nvarchar](128) NOT NULL,
	[StartedAt] [datetime2](3) NOT NULL,
	[SubmittedAt] [datetime2](3) NULL,
	[SubmittedBy] [nvarchar](128) NULL,
	[IsSubmitted] [bit] NOT NULL,
	[SubLocation] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ScanSessionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [Warehouse].[TblFIFOScanSessions] ADD  CONSTRAINT [DF_TblFIFOScanSessions_StartedAt]  DEFAULT (sysutcdatetime()) FOR [StartedAt]
GO

ALTER TABLE [Warehouse].[TblFIFOScanSessions] ADD  CONSTRAINT [DF_TblFIFOScanSessions_IsSubmitted]  DEFAULT ((0)) FOR [IsSubmitted]
GO

ALTER TABLE [Warehouse].[TblFIFOScanSessions]  WITH CHECK ADD  CONSTRAINT [FK_TblFIFOScanSessions_Investigation] FOREIGN KEY([InvestigationID])
REFERENCES [Warehouse].[TblFifoInvestigations] ([InvestigationID])
ON DELETE CASCADE
GO

ALTER TABLE [Warehouse].[TblFIFOScanSessions] CHECK CONSTRAINT [FK_TblFIFOScanSessions_Investigation]
GO

