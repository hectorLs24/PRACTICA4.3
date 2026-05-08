Create database SportsPlay
USE [SportsPlay]
GO
/****** Object:  Table [dbo].[Category]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Category](
	[CategoryID] [int] IDENTITY(1,1) NOT NULL,
	[Category] [nvarchar](50) NULL,
 CONSTRAINT [PK_Category] PRIMARY KEY CLUSTERED 
(
	[CategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Customer]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customer](
	[CustomerID] [int] IDENTITY(1,1) NOT NULL,
	[LastName] [nvarchar](50) NULL,
	[FirstName] [nvarchar](50) NULL,
	[MiddleInitial] [nvarchar](1) NULL,
	[Address] [nvarchar](50) NULL,
	[City] [nvarchar](50) NULL,
	[State] [nvarchar](2) NULL,
	[ZipCode] [nvarchar](5) NULL,
	[Phone] [nvarchar](20) NULL,
	[EmailAddress] [nvarchar](50) NULL,
	[Password] [nvarchar](10) NULL,
	[Notes] [nvarchar](max) NULL,
 CONSTRAINT [PK_Customer] PRIMARY KEY CLUSTERED 
(
	[CustomerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Employee]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Employee](
	[EmployeeID] [int] IDENTITY(1,1) NOT NULL,
	[LastName] [nvarchar](50) NULL,
	[FirstName] [nvarchar](50) NULL,
	[MiddleInitial] [nvarchar](1) NULL,
	[Address] [nvarchar](50) NULL,
	[City] [nvarchar](50) NULL,
	[State] [nvarchar](2) NULL,
	[ZipCode] [nvarchar](5) NULL,
	[Phone] [nvarchar](20) NULL,
	[EmailAddress] [nvarchar](50) NULL,
	[Password] [nvarchar](10) NULL,
	[Status] [nvarchar](1) NULL,
 CONSTRAINT [PK_Employee] PRIMARY KEY CLUSTERED 
(
	[EmployeeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Order]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Order](
	[OrderID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerID] [int] NULL,
	[EmployeeID] [int] NULL,
	[ShipperID] [int] NULL,
	[Date] [date] NULL,
	[LastName] [nvarchar](50) NULL,
	[FirstName] [nvarchar](50) NULL,
	[MiddleInitial] [nvarchar](1) NULL,
	[Address] [nvarchar](50) NULL,
	[City] [nvarchar](50) NULL,
	[State] [nvarchar](2) NULL,
	[ZipCode] [nvarchar](5) NULL,
	[Phone] [nvarchar](20) NULL,
 CONSTRAINT [PK_Invoice] PRIMARY KEY CLUSTERED 
(
	[OrderID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderLine]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderLine](
	[OrderLineID] [int] IDENTITY(1,1) NOT NULL,
	[OrderID] [int] NULL,
	[ProductID] [int] NULL,
	[Price] [decimal](18, 2) NULL,
	[Quantity] [tinyint] NULL,
 CONSTRAINT [PK_InvoiceLine] PRIMARY KEY CLUSTERED 
(
	[OrderLineID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Product]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Product](
	[ProductID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryID] [int] NULL,
	[SupplierID] [int] NULL,
	[Product] [nvarchar](50) NULL,
	[Description] [nvarchar](max) NULL,
	[Image] [nvarchar](50) NULL,
	[Price] [decimal](18, 2) NULL,
	[NumberInStock] [tinyint] NULL,
	[NumberOnOrder] [tinyint] NULL,
	[ReorderLevel] [tinyint] NULL,
 CONSTRAINT [PK_Product] PRIMARY KEY CLUSTERED 
(
	[ProductID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Shipper]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Shipper](
	[ShipperID] [int] IDENTITY(1,1) NOT NULL,
	[Shipper] [nvarchar](50) NULL,
	[PointOfContact] [nvarchar](50) NULL,
	[Address] [nvarchar](50) NULL,
	[City] [nvarchar](50) NULL,
	[State] [nvarchar](2) NULL,
	[ZipCode] [nvarchar](5) NULL,
	[Phone] [nvarchar](20) NULL,
	[EmailAddress] [nvarchar](50) NULL,
 CONSTRAINT [PK_Shipper] PRIMARY KEY CLUSTERED 
(
	[ShipperID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Supplier]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Supplier](
	[SupplierID] [int] IDENTITY(1,1) NOT NULL,
	[Supplier] [nvarchar](50) NULL,
	[PointOfContact] [nvarchar](50) NULL,
	[Address] [nvarchar](50) NULL,
	[City] [nvarchar](50) NULL,
	[State] [nvarchar](2) NULL,
	[ZipCode] [nvarchar](5) NULL,
	[Phone] [nvarchar](20) NULL,
	[EmailAddress] [nvarchar](50) NULL,
 CONSTRAINT [PK_Supplier] PRIMARY KEY CLUSTERED 
(
	[SupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Category] ON 

INSERT [dbo].[Category] ([CategoryID], [Category]) VALUES (1, N'Footwear - Men''s')
INSERT [dbo].[Category] ([CategoryID], [Category]) VALUES (2, N'Clothing - Men''s')
INSERT [dbo].[Category] ([CategoryID], [Category]) VALUES (3, N'Racquets')
INSERT [dbo].[Category] ([CategoryID], [Category]) VALUES (5, N'Footwear - Women''s')
INSERT [dbo].[Category] ([CategoryID], [Category]) VALUES (6, N'Clothing - Women''s')
SET IDENTITY_INSERT [dbo].[Category] OFF
GO
SET IDENTITY_INSERT [dbo].[Customer] ON 

INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (2, N'Jones', N'Jacob', N'J', N'7890 W. Jackson St.', N'Jackson', N'WY', N'89076', N'123-098-0987', N'jjones@somemail.com', N'abc', N'Keep this customer happy. He buys a lot of merchandise from us.')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (4, N'Thomas', N'Terry', N'T', N'8097 W. Teroka Ln. Apt. 5', N'Tontor', N'TN', N'78123', N'709-076-1235', N'tthomas@simplex.com', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (6, N'Wardall', N'Nathan', N'A', N'119 Pinewood Dr.', N'Indianapolis', N'IN', N'46217', N'317-435-9807', N'nathan.wardall@fc.edu', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (8, N'James', N'Larry', N'C', N'13234 Country St.', N'Cincinnati', N'OH', N'40242', N'832-234-5932', N'larrycjames@gmail.com', N'abc', N'Make sure he is happy. He buys alot from us.')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (9, N'Hopper', N'Jim', N'K', N'2043 Spooky Ln.', N'Hawkins', N'IN', N'46162', N'324-897-0342', N'jhopper@hcsd.in', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (10, N'James', N'William', N'R', N'1000 Green Rd.', N'Indianapolis', N'IN', N'46211', N'317-123-2343', N'wjames@yahoo.com', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (11, N'Thumper', N'Daniel', N'T', N'890 Southwind Blvd.', N'Washington', N'DC', N'20000', N'123-456-7890', N'dthumper@email.com', N'abc', N'This customer has a lot of great connections.')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (12, N'James', N'Markus', N'B', N'1234 Red Rd.', N'Chicago', N'IL', N'46356', N'219-123-4567', N'jamesmb@yahoo.com', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (13, N'Votto', N'Joey', N'D', N'789 Maple Ln.', N'Cincinatti', N'OH', N'54321', N'317-789-4867', N'vottojd@email.com', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (14, N'Rockinger', N'Otto', N'P', N'123 Powers Dr.', N'Ocean Shores', N'CA', N'46131', N'317-123-4567', N'otto.rockinger@rocketpower.com', N'abc', N'Nice person.')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (15, N'Neville', N'Allison', N'R', N'100 S. Red Arrow Way', N'Orlando', N'FL', N'11257', N'741-852-9630', N'arneville@email.com', N'abc', N'She is a long-time customer, so be sure to keep her informed of deals.')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (16, N'McKinney', N'Mary', N'R', N'560 E. Jefferson St.', N'Franklin', N'IN', N'46131', N'502-456-9832', N'mrmckinney@fc.com', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (17, N'Sampson', N'Tom', N'S', N'3289 Brick St.', N'Minneapolis', N'MN', N'73927', N'538-962-7329', N'tsampson@gmail.com', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (18, N'Kennan', N'Tanner', N'K', N'456 N. Southwest Rd.', N'Franklin', N'IN', N'46131', N'455-034-2468', N'tk@gmail.com', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (19, N'Summers', N'Dawn', N'K', N'123 Main St.', N'Sunnydale', N'CA', N'48769', N'565-551-2345', N'dsummers@hotmail.com', N'abc', N'Loyal customer.')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (20, N'Allen', N'Matt', N'T', N'770 N. Morton St.', N'Franklin', N'IN', N'46131', N'317-736-0908', N'mtallen@gmail.com', N'abc', N'Important customer.')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (21, N'Melrin', N'Fanny', N'G', N'102 Branigin Blvd.', N'Franklin', N'IN', N'46131', N'317-736-1161', N'fMelrin@gmail.com', N'abc', N'Great customer. Keep happy.')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (22, N'Sake', N'Rakeem', N'S', N'444 Indy Ln.', N'Indy', N'IN', N'46214', N'317-882-1243', N'rssake@email.com', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (25, N'Jackson', N'Janelle', N'A', N'67 Downtown Ln.', N'Cincinnati', N'OH', N'12758', N'205-222-4567', N'jajackson@psg.com', N'abc', N'')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (26, N'Manning', N'Patricia', N'W', N'500 S. Capitol Ave.', N'Indianapolis', N'IN', N'46225', N'812-653-8792', N'pmanning@colts.com', N'abc', N'Good customer.')
INSERT [dbo].[Customer] ([CustomerID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Notes]) VALUES (27, N'Scott', N'Samantha', N'K', N'123 Andrews St.', N'Franklin', N'IN', N'45367', N'317-444-5566', N'skscott@email.com', N'abc', N'')
SET IDENTITY_INSERT [dbo].[Customer] OFF
GO
SET IDENTITY_INSERT [dbo].[Employee] ON 

INSERT [dbo].[Employee] ([EmployeeID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Status]) VALUES (1, N'Billingsley', N'Beth', N'B', N'6785 Barker Rd.', N'Bickman', N'MS', N'68321', N'765-987-1432', N'bbillingsley@sportsplay.com', N'abc', N'S')
INSERT [dbo].[Employee] ([EmployeeID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Status]) VALUES (2, N'Regal', N'Richard', N'R', N'12 E. Rogard St.', N'Remington', N'RI', N'45901', N'328-987-6534', N'rregal@sportsplay.com', N'abc', N'M')
INSERT [dbo].[Employee] ([EmployeeID], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress], [Password], [Status]) VALUES (3, N'Davis', N'Donald', N'D', N'324 W. Dickens Dr.', N'Denver', N'CO', N'45489', N'435-220-1098', N'ddavis@sportsplay.com', N'abc', N'S')
SET IDENTITY_INSERT [dbo].[Employee] OFF
GO
SET IDENTITY_INSERT [dbo].[Order] ON 

INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (3, 4, 1, 2, CAST(N'2017-06-12' AS Date), N'Thomas', N'Tina', N'T', N'12 Terrace Lange Apt. 14C', N'Tareton', N'TX', N'60986', N'778-009-7534')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (6, 6, 2, 1, CAST(N'2019-11-01' AS Date), N'Wardman', N'Nathan', N'A', N'119 Pinewood Dr.', N'Indianapolis', N'IN', N'46217', N'317-435-9807')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (7, 8, 2, 1, CAST(N'2017-11-02' AS Date), N'James', N'Larry', N'C', N'13234 Country St.', N'Cincinnati', N'OH', N'40242', N'832-234-5932')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (8, 9, 1, 1, CAST(N'2017-11-07' AS Date), N'Hendrix', N'El', N'P', N'P.O. Box 1043 Labradore Ln.', N'Hawkins', N'IN', N'46162', N'812-597-6212')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (9, 10, 1, 2, CAST(N'2017-11-05' AS Date), N'James', N'Brian', N'R', N'1000 Green Rd.', N'Indianapolis', N'IN', N'46211', N'317-111-2343')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (10, 11, 1, 1, CAST(N'2017-10-31' AS Date), N'Thunderberg', N'Daniel', N'A', N'160 Penn Ave.', N'Washington', N'DC', N'20000', N'123-456-7890')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (15, 12, 2, 1, CAST(N'2017-10-01' AS Date), N'Johnson', N'Tiffany', N'M', N'0909 Valley Ln.', N'Steger', N'IL', N'46123', N'708-555-2739')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (16, 13, 1, 1, CAST(N'2017-05-11' AS Date), N'Veno', N'Joey', N'D', N'789 Maple Ln.', N'Cincinatti', N'OH', N'54321', N'423-494-5532')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (17, 14, 1, 1, CAST(N'2017-12-16' AS Date), N'Ranger', N'Otto', N'P', N'1234 Rocket Power St.', N'Ocean Shores', N'CA', N'46131', N'317-123-4567')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (18, 15, 1, 2, CAST(N'2017-11-04' AS Date), N'Nickels', N'Adrian', N'R', N'100 S Red Arrow Way', N'Orlando', N'FL', N'11257', N'741-852-9630')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (19, 16, 1, 2, CAST(N'2017-11-06' AS Date), N'Mann', N'James', N'R', N'560 E Jefferson St.', N'Franklin', N'IN', N'46131', N'502-456-9832')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (20, 17, 1, 2, CAST(N'2017-10-09' AS Date), N'Sampson', N'Tom', N'S', N'3289 Brick St.', N'Minneapolis', N'MN', N'73927', N'538-962-7329')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (21, 18, 1, 2, CAST(N'2017-11-04' AS Date), N'Kennedy', N'Tim', N'K', N'456 N. Southwest Rd.', N'Franklin', N'IN', N'46131', N'345-456-9899')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (22, 19, 1, 2, CAST(N'2017-11-05' AS Date), N'Summers', N'Dawn', N'K', N'123 Main St.', N'Sunnydale', N'CA', N'48769', N'555-111-2345')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (23, 20, 1, 2, CAST(N'2017-12-09' AS Date), N'Allen', N'Matt', N'T', N'770 N Morton St.', N'Franklin', N'IN', N'46131', N'317-736-0908')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (24, 21, 1, 2, CAST(N'2017-11-07' AS Date), N'Moon', N'Moses', N'A', N'13 Backer Street', N'Columbus', N'WY', N'24151', N'615-181-9182')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (25, 22, 1, 1, CAST(N'2015-06-08' AS Date), N'Danica', N'Cole', N'A', N'1234 Greg Ln.', N'Cincinnati', N'OH', N'45321', N'888-456-9468')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (27, 25, 1, 2, CAST(N'2017-11-05' AS Date), N'Newman', N'Jason', N'A', N'67 Downtown Ln.', N'Cincinnati', N'OH', N'46712', N'205-222-4567')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (28, 26, 2, 3, CAST(N'2017-01-01' AS Date), N'Magnuson', N'Payton', N'W', N'500 S Capitol Ave.', N'Indianapolis', N'IN', N'46225', N'812-653-8792')
INSERT [dbo].[Order] ([OrderID], [CustomerID], [EmployeeID], [ShipperID], [Date], [LastName], [FirstName], [MiddleInitial], [Address], [City], [State], [ZipCode], [Phone]) VALUES (29, 27, 1, 2, CAST(N'2017-10-25' AS Date), N'Stevens', N'Samantha', N'K', N'123 A St.', N'Franklin', N'IN', N'65876', N'317-444-5566')
SET IDENTITY_INSERT [dbo].[Order] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderLine] ON 

INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (4, 3, 3, CAST(149.00 AS Decimal(18, 2)), 4)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (10, 7, 5, CAST(195.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (11, 7, 7, CAST(69.95 AS Decimal(18, 2)), 2)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (13, 8, 2, CAST(75.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (14, 9, 8, CAST(85.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (15, 9, 7, CAST(69.95 AS Decimal(18, 2)), 2)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (16, 10, 3, CAST(199.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (17, 10, 9, CAST(150.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (18, 10, 20, CAST(25.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (19, 15, 9, CAST(150.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (20, 15, 12, CAST(106.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (21, 16, 8, CAST(85.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (22, 16, 2, CAST(75.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (23, 17, 2, CAST(35.20 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (25, 18, 8, CAST(85.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (26, 18, 15, CAST(85.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (27, 19, 7, CAST(69.95 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (28, 19, 14, CAST(127.50 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (29, 20, 4, CAST(229.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (30, 20, 5, CAST(195.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (32, 21, 7, CAST(69.95 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (33, 22, 5, CAST(195.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (34, 22, 20, CAST(25.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (35, 23, 9, CAST(150.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (36, 23, 8, CAST(85.00 AS Decimal(18, 2)), 2)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (39, 25, 2, CAST(75.00 AS Decimal(18, 2)), 3)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (42, 27, 7, CAST(69.95 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (43, 27, 3, CAST(199.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (44, 28, 3, CAST(199.00 AS Decimal(18, 2)), 5)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (45, 28, 5, CAST(195.00 AS Decimal(18, 2)), 4)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (46, 29, 10, CAST(150.00 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (47, 29, 14, CAST(127.50 AS Decimal(18, 2)), 1)
INSERT [dbo].[OrderLine] ([OrderLineID], [OrderID], [ProductID], [Price], [Quantity]) VALUES (56, 3, 2, CAST(150.00 AS Decimal(18, 2)), 2)
SET IDENTITY_INSERT [dbo].[OrderLine] OFF
GO
SET IDENTITY_INSERT [dbo].[Product] ON 

INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (2, 3, 2, N'Prince Lightning 110', N'Perfect for beginner and intermediate level players in search of power and comfort. There''s also plenty of spin for bringing the ball down on target. Head size: 110in². Length: 27.5". String Pattern: 16x19.', N'PL110.jpg', CAST(75.00 AS Decimal(18, 2)), 12, 0, 4)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (3, 3, 2, N'Prince Textreme Warrior 100', N'This fast and very spin friendly racquet offers amazing feel and plenty of pop. Although perfectly weighted for intermediates, the Warrior 100 has near universal appeal. Head size: 100in². Length:27in. String Pattern: 16x18.', N'PTW100.jpg', CAST(199.00 AS Decimal(18, 2)), 15, 0, 5)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (4, 3, 6, N'Babolat Pure Aero French Open', N'Babolat celebrates the sacred dirt of Roland Garros with this special French Open edition of the Pure Aero. Like the standard cosmetic, this racquet specializes in spin, power and precision. Head size: 100 in². String Pattern: 16x19. Standard Length.', N'BPAFO.jpg', CAST(229.00 AS Decimal(18, 2)), 8, 0, 3)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (5, 3, 6, N'Babolat Pure Aero Lite Pink', N'Dressed in hot pink, this light and explosive racquet offers user-friendly access to pace and spin. It also offers impressive stability for its weight class. Ideal for strong beginners, juniors and intermediates. Head size: 100in². String Pattern: 16x19. Standard Length.', N'BPALP.jpg', CAST(195.00 AS Decimal(18, 2)), 4, 2, 4)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (6, 3, 5, N'Head MxG 3', N'Intermediate players looking for easy access to power and spin should have a blast with this comfortably crisp racquet. Features Head''s innovative magnesium throat bridge. Head size: 100in². String Pattern: 16x18. Standard Length.', N'HM3.jpg', CAST(239.95 AS Decimal(18, 2)), 2, 2, 2)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (7, 3, 5, N'Head Graphene Prestige Rev Pro', N'The Prestige Mid gets lighter and faster. Anyone looking for the precision of small head size without the burden of bulk should take this one for a spin. Comes strung and ready to go. Head size: 93 in². Strung Weight: 11.2oz. Standard Length.', N'HGPRP.jpg', CAST(69.95 AS Decimal(18, 2)), 5, 0, 3)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (8, 2, 1, N'Nike Men''s Summer Flex Ace 7 Inch Short', N'Sport a clean look the next time you head out to play. Designed for Nike''s pros, this Flex Ace 7 inch Short features a woven material, a flat elastic waistband, front darts at waist for a superior fit, side pockets, laser cut perforations at sides, bonded hem for comfort, four-way stretch and a high density Swoosh at left leg hem.', N'NMSFA7S.jpg', CAST(85.00 AS Decimal(18, 2)), 20, 5, 20)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (9, 2, 1, N'Nike Men''s Summer RF Premier Jacket', N'This Nike Premier RF N98 Jacket will keep you warm in style both on and off the court. This Nike Tech Fleece jacket features a ribbed inset on back of collar, contrast neck taping, two-way zipper with zipper garage, large RF printed on inside back, bonded zippered side pockets, ribbing at cuffs and back bottom hem, laser cut perforations at underarms, printed RF monogram at right chest, an a printed Nike logo at left chest.', N'NMSRFPJ.jpg', CAST(150.00 AS Decimal(18, 2)), 15, 10, 15)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (10, 6, 1, N'Nike Women''s Summer Power Premier Romper', N'Capture a new on court style in the Nike Power Premier Romper. Bringing you exceptional comfort and freedom of movement during play, this romper features a zip entry at back, elastic binding, lightweight shorts with bonded bottom hem and a high density Swoosh at center. *Note: there are no built-in compression shorts.', N'NWSPPR.jpg', CAST(150.00 AS Decimal(18, 2)), 16, 0, 10)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (12, 5, 1, N'Nike Zoom Vapor 9.5 Tour Women''s ', N'Designed with speed and comfort in mind, these stable and quick shoes feature Nike''s customizable fit technology.', N'NZV9.5TWS.jpg', CAST(105.00 AS Decimal(18, 2)), 20, 0, 5)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (14, 5, 1, N'Nike Flare Women''s Shoe', N'Shoe of choice for world number one Serena Williams, this lightweight shoe has been designed for aggressive movers looking for stability in a quick package.', N'NFWS.jpg', CAST(127.50 AS Decimal(18, 2)), 4, 5, 5)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (15, 1, 1, N'Nike Zoom Vapor 9.5 Tour', N'Nike''s most popular tennis shoe is now even lighter and faster, featuring Nike''s Adaptive Fit construction in a completely seamless design.', N'NZV9.5T.jpg', CAST(105.00 AS Decimal(18, 2)), 30, 0, 10)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (16, 1, 4, N'Adidas Barricade 17 Pop Art', N'This Limited Edition Art Pack Barricade is inspired by Andy Warhol and the Pop Art movement of the 1950s. It still has the same new knit upper, memory foam heel padding and six month durability guarantee.', N'AB17PA.jpg', CAST(149.95 AS Decimal(18, 2)), 10, 5, 15)
INSERT [dbo].[Product] ([ProductID], [CategoryID], [SupplierID], [Product], [Description], [Image], [Price], [NumberInStock], [NumberOnOrder], [ReorderLevel]) VALUES (20, 2, 4, N'Adidas Men''s Reign on the Court T-Shirt', N'Celebrate tennis in London with this tongue in cheek Adidas Reign on the Court T-Shirt. This poly-cotton blend tee features a circular Adidas tennis logo on the front and screen print rain graphic on the back.', N'AMROTCT.jpg', CAST(25.00 AS Decimal(18, 2)), 0, 10, 5)
SET IDENTITY_INSERT [dbo].[Product] OFF
GO
SET IDENTITY_INSERT [dbo].[Shipper] ON 

INSERT [dbo].[Shipper] ([ShipperID], [Shipper], [PointOfContact], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress]) VALUES (1, N'UPS', N'Upton Unser', N'1 UPS Dr.', N'Union', N'NY', N'18976', N'845-089-0765', N'uunser@ups.com')
INSERT [dbo].[Shipper] ([ShipperID], [Shipper], [PointOfContact], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress]) VALUES (2, N'FedEx', N'Fred Freeman', N'100 FedEx Ave.', N'Freetown', N'IN', N'67954', N'125-876-7896', N'ffreeman@fedex.com')
INSERT [dbo].[Shipper] ([ShipperID], [Shipper], [PointOfContact], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress]) VALUES (3, N'USPS', N'Ursala Upton', N'1000 Post Office Way', N'Unger', N'CA', N'90090', N'498-098-1000', N'uupton@usps.com')
SET IDENTITY_INSERT [dbo].[Shipper] OFF
GO
SET IDENTITY_INSERT [dbo].[Supplier] ON 

INSERT [dbo].[Supplier] ([SupplierID], [Supplier], [PointOfContact], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress]) VALUES (1, N'Nike', N'Nate Niko', N'123 Nike Way', N'New City', N'ND', N'13265', N'316-980-1265', N'nniko@nike.com')
INSERT [dbo].[Supplier] ([SupplierID], [Supplier], [PointOfContact], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress]) VALUES (2, N'Prince', N'Phil Pelkin', N'098 Prince Rd.', N'Pingo', N'PA', N'87654', N'463-036-9988', N'ppelkin@prince.com')
INSERT [dbo].[Supplier] ([SupplierID], [Supplier], [PointOfContact], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress]) VALUES (4, N'Adidas', N'Alan Alte', N'100 Adidas Ln', N'Altuna', N'AZ', N'67890', N'234-098-0897', N'aalte@adidas.com')
INSERT [dbo].[Supplier] ([SupplierID], [Supplier], [PointOfContact], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress]) VALUES (5, N'Head', N'Hailey Hawkins', N'265 W. Head Ave.', N'Hankton', N'NH', N'45365', N'849-012-0873', N'hhawkins@head.com')
INSERT [dbo].[Supplier] ([SupplierID], [Supplier], [PointOfContact], [Address], [City], [State], [ZipCode], [Phone], [EmailAddress]) VALUES (6, N'Babolat', N'Bill Baker', N'9807 Bandy St.', N'Bakersfield', N'CA', N'90089', N'841-890-1274', N'bbaker@babolat.com')
SET IDENTITY_INSERT [dbo].[Supplier] OFF
GO
ALTER TABLE [dbo].[Order]  WITH CHECK ADD  CONSTRAINT [FK_Order_Customer] FOREIGN KEY([CustomerID])
REFERENCES [dbo].[Customer] ([CustomerID])
GO
ALTER TABLE [dbo].[Order] CHECK CONSTRAINT [FK_Order_Customer]
GO
ALTER TABLE [dbo].[Order]  WITH CHECK ADD  CONSTRAINT [FK_Order_Employee] FOREIGN KEY([EmployeeID])
REFERENCES [dbo].[Employee] ([EmployeeID])
GO
ALTER TABLE [dbo].[Order] CHECK CONSTRAINT [FK_Order_Employee]
GO
ALTER TABLE [dbo].[Order]  WITH CHECK ADD  CONSTRAINT [FK_Order_Shipper] FOREIGN KEY([ShipperID])
REFERENCES [dbo].[Shipper] ([ShipperID])
GO
ALTER TABLE [dbo].[Order] CHECK CONSTRAINT [FK_Order_Shipper]
GO
ALTER TABLE [dbo].[OrderLine]  WITH CHECK ADD  CONSTRAINT [FK_OrderLine_Order] FOREIGN KEY([OrderID])
REFERENCES [dbo].[Order] ([OrderID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[OrderLine] CHECK CONSTRAINT [FK_OrderLine_Order]
GO
ALTER TABLE [dbo].[OrderLine]  WITH CHECK ADD  CONSTRAINT [FK_OrderLine_Product] FOREIGN KEY([ProductID])
REFERENCES [dbo].[Product] ([ProductID])
GO
ALTER TABLE [dbo].[OrderLine] CHECK CONSTRAINT [FK_OrderLine_Product]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Category] FOREIGN KEY([CategoryID])
REFERENCES [dbo].[Category] ([CategoryID])
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Category]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Supplier] FOREIGN KEY([SupplierID])
REFERENCES [dbo].[Supplier] ([SupplierID])
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Supplier]
GO
/****** Object:  StoredProcedure [dbo].[EmployeeLogin]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Beasley, Robert E.
-- Create date: 20xx-xx-xx
-- Description:	Check employee login credentials.
-- =============================================
CREATE PROCEDURE [dbo].[EmployeeLogin]

    -- Add the parameters for the stored procedure here.
    @EmailAddress AS NVARCHAR(50),
    @Password AS NVARCHAR(10)

AS

BEGIN

	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here.
	SELECT EmployeeID, FirstName + ' ' + MiddleInitial + ' ' + LastName AS FullName
	  FROM Employee
	 WHERE EmailAddress = @EmailAddress
	   AND Password = @Password;

END
GO
/****** Object:  StoredProcedure [dbo].[ProductModify]    Script Date: 23/4/2026 08:46:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Beasley, Robert E.
-- Create date: 20xx-xx-xx
-- Description: Update the product.
-- =============================================
CREATE PROCEDURE [dbo].[ProductModify]

    -- Add the parameters for the stored procedure here.
    @ProductID AS INT,
    @CategoryID AS INT,
    @SupplierID AS INT,
    @Product AS NVARCHAR(50),
    @Description AS NVARCHAR(MAX),
    @Image AS NVARCHAR(50),
    @Price AS DEC(18,2),
    @NumberInStock AS TINYINT,
    @NumberOnOrder AS TINYINT,
    @ReorderLevel AS TINYINT,
    @RowCount AS INT OUTPUT

AS

BEGIN

    -- SET NOCOUNT ON added to prevent extra result sets from
    -- interfering with SELECT statements.
    SET NOCOUNT ON;

    -- Insert statements for procedure here.
    UPDATE Product
       SET CategoryID = @CategoryID,
           SupplierID = @SupplierID,
           Product = @Product,
           Description = @Description,
           Image = @Image,
           Price = @Price,
           NumberInStock = @NumberInStock,
           NumberOnOrder = @NumberOnOrder,
           ReorderLevel = @ReorderLevel
     WHERE ProductID = @ProductID;

    SELECT @RowCount = @@ROWCOUNT;

END
GO
