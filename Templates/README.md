# {{PROJECT_TITLE}}

{{PROJECT_DESCRIPTION}}

## Overview

This is a web application built with PowerShell Pode framework and styled with Start Bootstrap themes. The application provides a modern, responsive web interface with Bootstrap 5 styling and component support.

## Features

- **PowerShell Pode Backend**: Fast and lightweight web server framework
- **Bootstrap 5 Styling**: Modern, responsive UI components
- **Handlebars Templating**: Dynamic content rendering with partials support
- **Responsive Design**: Mobile-first responsive layouts
- **Modern JavaScript**: ES6+ features with Bootstrap JavaScript components

## Prerequisites

- PowerShell 5.1 or PowerShell 7+
- Pode PowerShell module

## Installation

1. Install the Pode module:
   ```powershell
   Install-Module -Name Pode -Scope CurrentUser
   ```

2. Clone or download this project

3. Navigate to the project directory:
   ```powershell
   cd "{{PROJECT_NAME}}"
   ```

## Running the Application

1. Start the server:
   ```powershell
   pwsh -File server.ps1
   ```

2. Open your web browser and navigate to:
   ```
   http://localhost:{{PORT}}
   ```

## Project Structure

```
{{PROJECT_NAME}}/
├── server.ps1              # Main server script
├── package.json            # Project metadata and dependencies
├── README.md              # This file
├── views/                 # Handlebars templates
│   ├── shared/           # Shared templates (layout, navbar, footer)
│   ├── home.hbs          # Home page template
│   ├── about.hbs         # About page template
│   ├── services.hbs      # Services page template
│   └── contact.hbs       # Contact page template
├── public/               # Static assets
│   ├── css/
│   │   └── styles.css    # Custom CSS styles
│   ├── js/
│   │   └── scripts.js    # Custom JavaScript
│   └── assets/
│       └── favicon.ico   # Site favicon
└── modules/              # PowerShell modules
    └── Handlebars/       # Handlebars.NET assembly (optional)
```

## Customization

### Adding New Pages

1. Create a new Handlebars template in the `views/` directory
2. Add a new route in `server.ps1`
3. Update the navigation in `views/shared/navbar.hbs`

### Styling

- Edit `public/css/styles.css` for custom styles
- Bootstrap 5 classes are available throughout the application
- Bootstrap Icons are included for iconography

### JavaScript

- Add custom JavaScript to `public/js/scripts.js`
- Bootstrap JavaScript components are automatically available

## API Endpoints

The application includes several API endpoints:

- `GET /health` - Health check endpoint
- `GET /api/info` - Application information

## Development

### Adding Handlebars Helpers

Custom Handlebars helpers can be added in the `server.ps1` file within the view engine configuration block.

### Static Files

Static files are served from the `public/` directory and are accessible via the `/static/` URL path.

## Dependencies

- **Pode**: PowerShell web framework
- **Bootstrap 5**: CSS framework
- **Bootstrap Icons**: Icon library
- **Handlebars.NET**: Templating engine (optional)

## Author

{{AUTHOR}}

## License

This project is licensed under the MIT License.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## Support

For support, please open an issue in the project repository or contact the development team.
