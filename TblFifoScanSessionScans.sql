USE [Engineering]
GO

/****** Object:  Table [Warehouse].[TblFifoScanSessionScans]    Script Date: 04/09/2025 10:29:41 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [Warehouse].[TblFifoScanSessionScans](
	[ScanSessionScanID] [bigint] IDENTITY(1,1) NOT NULL,
	[ScanSessionID] [bigint] NOT NULL,
	[SeqNo] [int] NOT NULL,
	[StockCode] [varchar](29) NOT NULL,
	[DateCode] [int] NOT NULL,
	[Version] [varchar](10) NOT NULL,
	[Qty] [int] NOT NULL,
	[ScannedAt] [datetime2](3) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ScanSessionScanID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_ScanSession_Seq] UNIQUE NONCLUSTERED 
(
	[ScanSessionID] ASC,
	[SeqNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [Warehouse].[TblFifoScanSessionScans] ADD  CONSTRAINT [DF_ScanAt]  DEFAULT (sysutcdatetime()) FOR [ScannedAt]
GO

ALTER TABLE [Warehouse].[TblFifoScanSessionScans]  WITH CHECK ADD  CONSTRAINT [FK_ScanSession] FOREIGN KEY([ScanSessionID])
REFERENCES [Warehouse].[TblFIFOScanSessions] ([ScanSessionID])
ON DELETE CASCADE
GO

ALTER TABLE [Warehouse].[TblFifoScanSessionScans] CHECK CONSTRAINT [FK_ScanSession]
GO

