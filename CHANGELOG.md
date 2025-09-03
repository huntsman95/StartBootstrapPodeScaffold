# Changelog

All notable changes to the StartBootstrapPodeScaffold module will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2025-09-02

### Major Restructuring - Template-Based Architecture

### Added
- **Template-Based Architecture**: Complete restructuring to use external template files
- **Templates Directory**: Organized template files in `Templates/` directory structure
- **Binary File Support**: Can now copy DLL files and other binary assets (Handlebars.NET assembly)
- **Maintainable Structure**: Separated concerns between module logic and template content
- **Dynamic Navbar Generation**: Automatically generates navigation items based on pages
- **Generic Page Template**: Fallback template for custom pages not explicitly defined

### Changed
- **BREAKING**: Complete rewrite of module architecture
- **Template Files**: All content now stored in separate template files with placeholder replacement
- **File Organization**: Better separation of static assets, view templates, and configuration
- **Module Size**: Significantly reduced module file size by externalizing templates
- **Maintainability**: Much easier to modify templates without changing module code

### Template Structure
```
Templates/
├── server.ps1              # Server template with placeholders
├── package.json            # Package template
├── README.md               # README template
├── views/                  # View templates
│   ├── shared/             # Shared component templates
│   ├── home.hbs            # Page-specific templates
│   ├── about.hbs
│   ├── contact.hbs
│   ├── services.hbs
│   └── generic.hbs         # Generic page template
├── public/                 # Static asset templates
│   ├── css/styles.css
│   └── js/scripts.js
└── modules/                # Module templates (including DLLs)
    └── Handlebars/         # Handlebars.NET assembly
```

### Technical Improvements
- **Placeholder System**: Robust placeholder replacement system
- **File Copying**: Proper handling of binary files and directory structures
- **Error Handling**: Better error handling for missing templates
- **Extensibility**: Easy to add new templates and modify existing ones
- **Version Management**: Clear versioning with major version bump

### Benefits
- **Easier Maintenance**: Templates can be modified without touching PowerShell code
- **Better Organization**: Clear separation between logic and content
- **Binary Support**: Can include DLL files and other binary assets
- **Customization**: Users can modify templates in their module installation
- **Performance**: Faster execution due to file-based operations vs string building

## [1.0.2] - 2025-09-02

### Fixed
- **Card Hover Effects**: Completely removed all hover animations and effects from cards to match reference design
- Cards now have no hover interaction, maintaining clean, static appearance like the original

### Removed
- All card hover CSS transitions and effects
- Box-shadow animation on card hover
- Transform and transition properties for cards

## [1.0.1] - 2025-09-02

### Fixed
- **Footer Styling**: Reduced footer padding from `py-4` to `py-3` to match reference design
- **Footer Layout**: Simplified footer structure to match the original ACH Collector design
- **Footer Text**: Changed from `text-white` to `text-light` for better consistency
- **Footer Container**: Changed from `container` to `container-fluid` for full-width layout
- **Card Hover Animation**: Removed `transform: translateY(-2px)` animation that caused unwanted movement
- **Card Hover Effect**: Replaced with subtle box-shadow animation for better UX

### Changed
- Footer now displays: `© Year ProjectTitle. All rights reserved.` and `Version | Powered by Pode`
- Card hover effect now uses `box-shadow` transition instead of `transform` for smoother interaction
- Footer uses more compact design similar to the reference implementation

## [1.0.0] - 2025-09-02

### Added
- Initial release of StartBootstrapPodeScaffold module
- `New-StartBootstrapPodeApp` cmdlet for generating Pode web applications
- Support for custom project names, titles, and descriptions
- Configurable page generation with default pages (home, about, services, contact)
- Bootstrap 5 responsive design templates
- Handlebars.NET templating support with shared partials
- Custom CSS and JavaScript scaffolding
- Static asset management structure
- API endpoint templates (health check, info)
- Comprehensive documentation and examples
- Installation script for easy module deployment
- Lorem ipsum content generation for prototyping
- Modern web development best practices integration

### Features
- **Project Structure**: Complete Pode application scaffolding
- **Bootstrap Integration**: Latest Bootstrap 5 CSS framework
- **Responsive Design**: Mobile-first responsive layouts
- **Template System**: Handlebars templates with shared components
- **Custom Styling**: Professional CSS with CSS custom properties
- **JavaScript Support**: Modern JavaScript with Bootstrap components
- **Form Validation**: Client-side form validation setup
- **API Ready**: RESTful API endpoint structure
- **Documentation**: Auto-generated README and documentation
- **Extensible**: Easy to customize and extend

### Technical Details
- PowerShell 5.1+ compatibility
- Pode framework integration
- Bootstrap 5.3.0 CDN integration
- Bootstrap Icons 1.10.0 support
- Handlebars.NET template engine support
- Session middleware configuration
- Error logging setup
- Static file serving configuration

### Templates Included
- **Layout Templates**: Main layout, head, navbar, footer, scripts
- **Page Templates**: Home, about, services, contact (customizable)
- **Shared Components**: Reusable Handlebars partials
- **CSS Framework**: Custom styles with Bootstrap integration
- **JavaScript Framework**: Modern JavaScript with form validation

### Documentation
- Comprehensive README with usage examples
- Detailed module documentation
- Installation guide
- Troubleshooting section
- Best practices guide
- API documentation
- Customization instructions

## [Unreleased]

### Planned Features
- Theme selection (multiple Bootstrap themes)
- Database integration templates
- Authentication scaffolding
- Docker deployment templates
- Azure/AWS deployment guides
- Additional page templates (blog, portfolio, e-commerce)
- PowerShell Gallery publication
- Visual Studio Code integration
- Unit test templates
- CI/CD pipeline templates

### Potential Improvements
- Interactive CLI for project creation
- Theme marketplace integration
- Component library expansion
- Performance optimization templates
- SEO optimization features
- Progressive Web App (PWA) support
- TypeScript support
- SASS/SCSS compilation support
- Hot reload development mode
- Automatic dependency management
