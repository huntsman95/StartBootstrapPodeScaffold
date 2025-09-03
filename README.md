# Start Bootstrap Pode Scaffold Generator

A PowerShell module for generating Start Bootstrap themed Pode web application scaffolding.

## Overview

This module provides a simple cmdlet `New-StartBootstrapPodeApp` that generates a complete Pode web application structure with Start Bootstrap theming, including:

- Server configuration with Pode framework
- Handlebars templating support
- Bootstrap 5 responsive design
- Common page layouts (Home, About, Services, Contact)
- Static asset management
- Custom styling and JavaScript

## Installation

1. Copy the `StartBootstrapPodeScaffold` folder to your PowerShell modules directory
2. Import the module:

```powershell
Import-Module StartBootstrapPodeScaffold
```

## Usage

### Basic Usage

```powershell
New-StartBootstrapPodeApp -ProjectName "MyWebApp" -ProjectTitle "My Web Application" -Author "John Doe"
```

### Advanced Usage

```powershell
New-StartBootstrapPodeApp -ProjectName "DashboardApp" `
                         -ProjectTitle "Analytics Dashboard" `
                         -ProjectDescription "A comprehensive analytics dashboard" `
                         -Author "Development Team" `
                         -Port 3000 `
                         -Pages @("dashboard", "reports", "analytics", "settings")
```

## Parameters

- **ProjectName** (Required): The name of the project/application
- **ProjectTitle** (Optional): The display title for the application (defaults to ProjectName)
- **ProjectDescription** (Optional): A brief description of the project
- **Author** (Optional): The author of the project (defaults to current username)
- **OutputPath** (Optional): The path where the project should be created (defaults to current directory)
- **Port** (Optional): The port number for the web server (defaults to 8080)
- **IncludeHandlebars** (Optional): Whether to include Handlebars.NET support (defaults to true)
- **Pages** (Optional): Array of page names to create (defaults to @("home", "about", "contact", "services"))

## Generated Structure

The module creates a complete project structure including:

```
ProjectName/
├── server.ps1              # Main Pode server script
├── package.json            # Project metadata
├── README.md              # Project documentation
├── views/                 # Handlebars templates
│   ├── shared/           # Shared components
│   └── [pages].hbs       # Individual page templates
├── public/               # Static assets
│   ├── css/styles.css    # Custom CSS
│   ├── js/scripts.js     # Custom JavaScript
│   └── assets/           # Images and other assets
└── modules/              # PowerShell modules directory
```

## Features

- **Responsive Design**: Bootstrap 5 responsive grid and components
- **Modern Styling**: Clean, professional Start Bootstrap theme
- **Handlebars Support**: Dynamic templating with partials
- **Lorem Ipsum Content**: Placeholder content for quick prototyping
- **API Endpoints**: Basic health check and info endpoints
- **Error Handling**: Graceful error handling and logging
- **Form Validation**: Client-side form validation
- **Accessibility**: ARIA labels and semantic HTML

## Requirements

- PowerShell 5.1 or later
- Pode PowerShell module

## Examples

### Creating a Simple Blog

```powershell
New-StartBootstrapPodeApp -ProjectName "MyBlog" `
                         -ProjectTitle "Personal Blog" `
                         -Pages @("home", "blog", "about", "contact")
```

### Creating a Business Website

```powershell
New-StartBootstrapPodeApp -ProjectName "CompanyWebsite" `
                         -ProjectTitle "ACME Corporation" `
                         -ProjectDescription "Corporate website for ACME Corporation" `
                         -Pages @("home", "about", "services", "portfolio", "contact")
```

### Creating a Dashboard Application

```powershell
New-StartBootstrapPodeApp -ProjectName "AdminDashboard" `
                         -ProjectTitle "Admin Dashboard" `
                         -Port 3000 `
                         -Pages @("dashboard", "users", "reports", "settings")
```

## License

MIT License - Feel free to use and modify as needed.
