# TRS-POS: Point of Sale System

[![Build Status](https://img.shields.io/github/workflow/status/yourusername/TRS-POS/CI)](https://github.com/yourusername/TRS-POS/actions)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![.NET Framework](https://img.shields.io/badge/.NET%20Framework-4.7.2-blue.svg)](https://dotnet.microsoft.com/download/dotnet-framework/net472)

## Table of Contents

- [Overview](#overview)
- [Repository Structure](#repository-structure)
- [Tech Stack](#tech-stack)
- [Quick Start](#quick-start)
- [Installation & Setup](#installation--setup)
- [Configuration](#configuration)
- [Running the App](#running-the-app)
- [Usage](#usage)
- [Testing](#testing)
- [Build & Release](#build--release)
- [Deployment](#deployment)
- [Security](#security)
- [Performance & Scaling](#performance--scaling)
- [Observability](#observability)
- [Troubleshooting & FAQ](#troubleshooting--faq)
- [Roadmap](#roadmap)

## Overview

TRS-POS is a comprehensive Point of Sale system built with C# .NET Framework, designed to streamline retail operations with robust inventory management, sales processing, and reporting capabilities. The system features a modern Metro UI, barcode scanning integration, and SQL Server database backend for reliable data storage and retrieval.

Key features:
- **Intuitive Sales Interface**: Process transactions quickly with barcode scanning support
- **Complete Inventory Management**: Track stock levels, receive alerts for low inventory
- **Detailed Reporting**: Generate sales, inventory, and performance reports
- **User Role Management**: Control access with customizable permission levels
- **Barcode Generation**: Create and print product barcodes directly from the application

## Repository Structure

```
TRS-POS/
├── PosSystem/                # Main application project
│   ├── bin/                  # Compiled binaries
│   ├── Forms/                # Windows Forms UI components
│   ├── Reports/              # RDLC report templates
│   ├── Resources/            # Application resources
│   └── PosSystem.csproj      # Project file
├── PosSystem.sln             # Solution file
├── Setup/                    # Setup and installation scripts
│   ├── setup-database.sql    # Database initialization script
│   └── setup.bat             # Automated setup script
├── .env.example              # Environment variables template
├── build.bat                 # Build automation script
├── ci.yml                    # GitHub Actions CI workflow
├── README.md                 # This documentation
└── SS/                       # Screenshots
```

## Tech Stack

- **Framework**: .NET Framework 4.7.2
- **UI**: Windows Forms with MetroModernUI
- **Database**: Microsoft SQL Server
- **Reporting**: Microsoft Report Viewer (RDLC)
- **Barcode**: ZXing.Net, BarcodeStandard, AForge
- **Build Tools**: MSBuild
- **CI/CD**: GitHub Actions

## Quick Start

The fastest way to get TRS-POS running:

```powershell
# Clone the repository

# Run the setup script (creates database, tables, and default admin user)
.\build.bat setup

# Build and run the application
.\build.bat build
.\build.bat run
```

Login with default credentials:
- Username: `admin`
- Password: `admin`

## Installation & Setup

### Prerequisites

- Windows 10 or newer
- .NET Framework 4.7.2 or higher
- SQL Server 2016 Express or higher
- Visual Studio 2019+ (for development only)

### Installation Steps

1. **Clone the repository**
   ```powershell
   ```

2. **Database Setup**
   ```powershell
   .\build.bat setup
   ```
   This script:
   - Checks for SQL Server installation
   - Creates the POSDB database
   - Initializes all required tables
   - Creates a default admin user

3. **Build the application**
   ```powershell
   .\build.bat build
   ```

4. **Manual Installation (Alternative)**
   If the automated setup doesn't work:
   - Run SQL Server Management Studio
   - Execute the `Setup\setup-database.sql` script manually
   - Update the connection string in `App.config`

## Configuration

TRS-POS uses both configuration files and environment variables for settings.

### Environment Variables

Create a `.env` file based on the provided `.env.example`:

```
POS_DB_SERVER=localhost\SQLEXPRESS
POS_DB_NAME=POSDB
POS_DB_USER=sa
POS_DB_PASSWORD=yourpassword
LOG_LEVEL=INFO
```

### Configuration Settings

| Name | Type | Default | Required | Description |
|------|------|---------|----------|-------------|
| POS_DB_SERVER | String | localhost\SQLEXPRESS | Yes | SQL Server instance name |
| POS_DB_NAME | String | POSDB | Yes | Database name |
| POS_DB_USER | String | sa | Yes | Database username |
| POS_DB_PASSWORD | String | - | Yes | Database password |
| LOG_LEVEL | String | INFO | No | Application logging level |

The application also uses `App.config` for additional settings. You can modify this file directly or through the application's settings interface.

## Running the App

### Development Mode

```powershell
.\build.bat run
```

### Production Mode

```powershell
.\PosSystem\bin\Release\PosSystem.exe
```

The application will start and present a login screen. Use the default admin credentials for first-time login.

## Usage

### Login

1. Start the application
2. Enter credentials (default: admin/admin)
3. Click "Login"

### Sales Processing

1. Navigate to "POS" from the main dashboard
2. Scan product barcodes or search products manually
3. Add items to cart
4. Apply discounts if needed
5. Complete the transaction
6. Print or email receipt

### Inventory Management

1. Navigate to "Inventory" from the main dashboard
2. Add new products with "Add Product"
3. Update existing products with "Edit"
4. Monitor stock levels in the "Stock" tab
5. Generate barcodes with "Create Barcode"

### Reporting

1. Navigate to "Reports" from the main dashboard
2. Select report type (Sales, Inventory, etc.)
3. Set date range and other parameters
4. Generate and view the report
5. Export to PDF, Excel, or print directly

## Testing

TBD - The current version does not include automated tests. Future versions will incorporate:

- Unit tests for core business logic
- Integration tests for database operations
- UI automation tests for critical workflows

## Build & Release

### Build Process

```powershell
# Clean the solution
.\build.bat clean

# Build in Debug mode
.\build.bat build

# Build in Release mode
.\build.bat build-release
```

### CI/CD

The repository includes GitHub Actions workflows in `.github/workflows/ci.yml` that:

1. Builds the application on each push and pull request
2. Runs on Windows Server 2019
3. Sets up MSBuild and NuGet
4. Restores NuGet packages
5. Builds the solution in Release configuration
6. Uploads build artifacts

## Deployment

### Prerequisites

- Windows Server 2016 or newer
- .NET Framework 4.7.2 or higher
- SQL Server 2016 or higher

### Deployment Steps

1. **Prepare the server**
   - Install .NET Framework 4.7.2+
   - Install SQL Server
   - Configure firewall rules

2. **Deploy the application**
   - Copy the Release build to the server
   - Run the setup script to initialize the database
   ```powershell
   .\Setup\setup.bat
   ```

3. **Configure the application**
   - Update the connection string in App.config
   - Set environment variables if needed

4. **Create a shortcut**
   - Create a desktop shortcut to PosSystem.exe for easy access

## Security

### Authentication & Authorization

- Username/password authentication
- Role-based access control (Admin, Manager, Cashier)
- Session timeout after inactivity

### Data Protection

- Passwords stored with basic hashing (future versions will use stronger algorithms)
- Connection strings stored securely
- Database access restricted by SQL Server authentication

### Security Checklist

- [x] User authentication
- [x] Role-based permissions
- [ ] Password complexity requirements
- [ ] Audit logging
- [ ] Data encryption at rest
- [ ] Regular security updates

## Performance & Scaling

### Performance Considerations

- The application is designed for single-store operations
- Can handle databases with up to 100,000 products
- Reporting may slow down with large datasets

### Optimization Tips

- Regular database maintenance
- Index optimization for SQL Server
- Periodic cleanup of transaction history

## Observability

### Logging

- Application logs stored in `%APPDATA%\PosSystem\logs`
- SQL Server logs for database operations
- Error messages displayed in the UI for critical issues

### Monitoring

- Database size and performance should be monitored manually
- No built-in metrics collection (future enhancement)

## Troubleshooting & FAQ

### Common Issues

1. **Database connection failed**
   - Verify SQL Server is running
   - Check connection string in App.config
   - Ensure firewall allows SQL Server connections

2. **Login issues**
   - Reset admin password using SQL query:
     ```sql
     UPDATE tblUser SET password = 'admin' WHERE username = 'admin'
     ```

3. **Barcode scanner not working**
   - Ensure scanner is configured as keyboard emulation
   - Test scanner in Notepad to verify it's working

4. **Reports not displaying**
   - Verify Microsoft Report Viewer is installed
   - Check database permissions for report queries

5. **Slow performance**
   - Run database maintenance tasks
   - Close unused applications
   - Verify system meets minimum requirements

### Error Codes

- E1001: Database connection error
- E2001: Authentication failure
- E3001: Product not found
- E4001: Insufficient stock
- E5001: Report generation error

## Roadmap

Planned enhancements for future releases:

- Cloud synchronization for multi-store operations
- Mobile companion app for inventory management
- Enhanced security with modern authentication
- Customer loyalty program
- E-commerce integration
- Automated backup and recovery
- Comprehensive test suite
