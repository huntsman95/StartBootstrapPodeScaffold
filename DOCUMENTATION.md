# StartBootstrapPodeScaffold Module Documentation

## Module Overview

The StartBootstrapPodeScaffold module is a PowerShell module designed to quickly generate Start Bootstrap themed Pode web applications. It creates a complete project structure with modern web development best practices.

## Installation and Setup

### Prerequisites
- PowerShell 5.1 or later
- Pode module (install with `Install-Module -Name Pode`)

### Installing the Module
1. Copy the `StartBootstrapPodeScaffold` folder to your PowerShell modules directory
2. Import the module: `Import-Module StartBootstrapPodeScaffold`

## Main Cmdlet: New-StartBootstrapPodeApp

### Syntax
```powershell
New-StartBootstrapPodeApp 
    [-ProjectName] <String> 
    [[-ProjectTitle] <String>] 
    [[-ProjectDescription] <String>] 
    [[-Author] <String>] 
    [[-OutputPath] <String>] 
    [[-Port] <Int32>] 
    [[-IncludeHandlebars] <Boolean>] 
    [[-Pages] <String[]>]
```

### Parameters

#### -ProjectName [Required]
The name of the project. This will be used for the directory name and internal references.
- Type: String
- Position: 1
- Required: Yes

#### -ProjectTitle [Optional]
The display title for the application. If not provided, defaults to ProjectName.
- Type: String
- Position: 2
- Default: ProjectName value

#### -ProjectDescription [Optional]
A brief description of the project.
- Type: String
- Default: "A web application built with Pode and Start Bootstrap"

#### -Author [Optional]
The author of the project.
- Type: String
- Default: Current username ($env:USERNAME)

#### -OutputPath [Optional]
The path where the project should be created.
- Type: String
- Default: Current directory

#### -Port [Optional]
The port number for the web server.
- Type: Int32
- Default: 8080

#### -IncludeHandlebars [Optional]
Whether to include Handlebars.NET support.
- Type: Boolean
- Default: $true

#### -Pages [Optional]
Array of page names to create.
- Type: String[]
- Default: @("home", "about", "contact", "services")

## Generated Project Structure

```
ProjectName/
├── server.ps1                 # Main Pode server script
├── package.json              # NPM-style project metadata
├── README.md                 # Project documentation
├── views/                    # Handlebars templates
│   ├── shared/              # Shared components
│   │   ├── layout.hbs       # Main layout template
│   │   ├── head.hbs         # HTML head section
│   │   ├── navbar.hbs       # Navigation bar
│   │   ├── footer.hbs       # Footer section
│   │   └── scripts.hbs      # JavaScript includes
│   ├── home.hbs             # Home page template
│   ├── about.hbs            # About page template
│   ├── contact.hbs          # Contact page template
│   ├── services.hbs         # Services page template
│   └── [custom].hbs         # Additional custom pages
├── public/                  # Static assets
│   ├── css/
│   │   └── styles.css       # Custom CSS styles
│   ├── js/
│   │   └── scripts.js       # Custom JavaScript
│   └── assets/
│       └── favicon.ico      # Site favicon
└── modules/                 # PowerShell modules
    └── Handlebars/          # Handlebars.NET assembly location
```

## Features

### Front-end Features
- **Bootstrap 5**: Latest version with responsive grid system
- **Bootstrap Icons**: Comprehensive icon library
- **Custom CSS**: Professional styling with CSS custom properties
- **Responsive Design**: Mobile-first approach
- **Form Validation**: Client-side validation with Bootstrap classes
- **Smooth Animations**: CSS transitions and hover effects

### Back-end Features
- **Pode Framework**: Fast PowerShell web server
- **Handlebars Templating**: Dynamic content with partials support
- **Static File Serving**: Efficient static asset delivery
- **Session Management**: Built-in session middleware
- **Error Logging**: Comprehensive error handling
- **API Endpoints**: RESTful API structure
- **Health Checks**: Application monitoring endpoints

### Development Features
- **Lorem Ipsum Content**: Ready-to-use placeholder content
- **Modular Structure**: Organized code structure
- **Extensible**: Easy to add new pages and features
- **Documentation**: Complete README and inline comments
- **Best Practices**: Follows PowerShell and web development standards

## Usage Examples

### Example 1: Basic Business Website
```powershell
New-StartBootstrapPodeApp -ProjectName "CompanyWebsite" `
                         -ProjectTitle "ACME Corporation" `
                         -ProjectDescription "Official website for ACME Corporation" `
                         -Author "Web Development Team" `
                         -Pages @("home", "about", "services", "portfolio", "contact")
```

### Example 2: Personal Portfolio
```powershell
New-StartBootstrapPodeApp -ProjectName "MyPortfolio" `
                         -ProjectTitle "John Doe - Portfolio" `
                         -ProjectDescription "Personal portfolio and blog" `
                         -Author "John Doe" `
                         -Port 3000 `
                         -Pages @("home", "about", "portfolio", "blog", "contact")
```

### Example 3: Administrative Dashboard
```powershell
New-StartBootstrapPodeApp -ProjectName "AdminPanel" `
                         -ProjectTitle "Admin Dashboard" `
                         -ProjectDescription "Administrative control panel" `
                         -Port 8090 `
                         -Pages @("dashboard", "users", "reports", "analytics", "settings")
```

## Customization Guide

### Adding New Pages
1. Create a new `.hbs` file in the `views/` directory
2. Add a corresponding route in `server.ps1`
3. Update the navigation in `views/shared/navbar.hbs`

### Modifying Styles
- Edit `public/css/styles.css` for custom styles
- Bootstrap 5 CSS custom properties are available for theming
- Use Bootstrap utility classes for rapid styling

### Adding JavaScript Functionality
- Add custom code to `public/js/scripts.js`
- Bootstrap JavaScript components are automatically available
- jQuery is not included by default (Bootstrap 5 uses vanilla JS)

### Database Integration
The scaffold provides a foundation for adding database connectivity:
- Add database modules to the `modules/` directory
- Create data access functions in separate PowerShell files
- Implement CRUD operations in route handlers

## API Endpoints

### Built-in Endpoints
- `GET /health` - Application health check
- `GET /api/info` - Application information
- `GET /static/*` - Static file serving

### Adding Custom API Endpoints
```powershell
Add-PodeRoute -Method Get -Path '/api/custom' -ScriptBlock {
    $data = @{ message = "Custom API endpoint" }
    Write-PodeJsonResponse -Value $data
}
```

## Troubleshooting

### Common Issues

#### Module Import Errors
```powershell
# Ensure the module is in the correct location
Get-Module -ListAvailable StartBootstrapPodeScaffold

# Force reimport if needed
Remove-Module StartBootstrapPodeScaffold -Force
Import-Module StartBootstrapPodeScaffold -Force
```

#### Pode Module Missing
```powershell
# Install Pode module
Install-Module -Name Pode -Scope CurrentUser
```

#### Port Already in Use
Change the port number when creating the application:
```powershell
New-StartBootstrapPodeApp -ProjectName "MyApp" -Port 8081
```

#### Handlebars Assembly Missing
The module works without Handlebars.NET but with reduced functionality. To add full Handlebars support:
1. Download Handlebars.NET assembly
2. Place in `modules/Handlebars/` directory
3. Restart the application

## Best Practices

### Development
- Use the generated README.md as a starting point for documentation
- Follow PowerShell coding standards for server-side code
- Use Bootstrap classes instead of custom CSS when possible
- Implement proper error handling in route handlers

### Production Deployment
- Review and update default security settings
- Configure proper logging levels
- Set up monitoring for the health check endpoint
- Use HTTPS in production environments
- Implement authentication and authorization as needed

### Performance
- Optimize static assets (minify CSS/JS)
- Use CDN for Bootstrap and icon resources
- Implement caching strategies for dynamic content
- Monitor memory usage for long-running applications

## Contributing

To contribute to the module:
1. Fork the repository
2. Create a feature branch
3. Make changes with proper documentation
4. Test thoroughly
5. Submit a pull request

## License

This module is provided under the MIT License. Feel free to use, modify, and distribute as needed.
