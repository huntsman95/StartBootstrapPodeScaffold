# StartBootstrapPodeScaffold v2.0.0 - Template-Based Architecture

## 🎯 **Major Improvements**

The module has been completely restructured to use a **template-based architecture** for better maintainability and functionality.

## 🏗️ **New Architecture Overview**

### **Before (v1.x) - Monolithic**
- All templates embedded as strings in PowerShell module
- No support for binary files (DLLs)
- Difficult to maintain and customize templates
- Large module file size

### **After (v2.0) - Template-Based**
- External template files with placeholder replacement
- Full support for binary files and complex directory structures
- Easy template customization and maintenance
- Modular, maintainable codebase

## 📁 **New Module Structure**

```
StartBootstrapPodeScaffold/
├── StartBootstrapPodeScaffold.psd1     # Module manifest
├── StartBootstrapPodeScaffold.psm1     # Module logic (template processing)
├── README.md                           # Module documentation
├── DOCUMENTATION.md                    # Comprehensive docs
├── CHANGELOG.md                        # Version history
├── Install.ps1                         # Installation script
├── Examples.ps1                        # Usage examples
└── Templates/                          # Template files directory
    ├── server.ps1                      # Server template with placeholders
    ├── package.json                    # Package template
    ├── README.md                       # Project README template
    ├── views/                          # View templates
    │   ├── shared/                     # Shared component templates
    │   │   ├── layout.hbs
    │   │   ├── head.hbs
    │   │   ├── navbar.hbs
    │   │   ├── footer.hbs
    │   │   └── scripts.hbs
    │   ├── home.hbs                    # Page-specific templates
    │   ├── about.hbs
    │   ├── contact.hbs
    │   ├── services.hbs
    │   └── generic.hbs                 # Fallback template
    ├── public/                         # Static asset templates
    │   ├── css/styles.css
    │   └── js/scripts.js
    └── modules/                        # Module templates
        └── Handlebars/                 # Binary files (DLLs)
            ├── Handlebars.dll
            └── Handlebars.xml
```

## 🔧 **How It Works**

### **1. Template Processing**
- Module reads template files from `Templates/` directory
- Replaces placeholders like `{{PROJECT_TITLE}}` with actual values
- Generates complete project structure

### **2. Placeholder System**
Common placeholders used throughout templates:
- `{{PROJECT_NAME}}` - Project name
- `{{PROJECT_TITLE}}` - Display title
- `{{PROJECT_DESCRIPTION}}` - Project description
- `{{AUTHOR}}` - Author name
- `{{PORT}}` - Server port
- `{{NAVBAR_ITEMS}}` - Dynamic navigation items
- `{{PAGE_TITLE}}` - Individual page titles

### **3. File Operations**
- **Text Files**: Processed with placeholder replacement
- **Binary Files**: Copied directly (DLLs, images, etc.)
- **Directory Structure**: Maintained exactly as in templates

## ✨ **Key Benefits**

### **1. Maintainability**
- **Easy Template Updates**: Modify templates without touching PowerShell code
- **Clear Separation**: Logic separate from content
- **Version Control**: Templates can be tracked and managed independently

### **2. Functionality**
- **Binary File Support**: Can include DLL files, assemblies, images
- **Complex Structures**: Supports nested directories and file hierarchies
- **Dynamic Content**: Smart placeholder replacement system

### **3. Customization**
- **Template Modification**: Users can customize templates locally
- **Easy Extensions**: Add new templates by simply creating files
- **Flexible Pages**: Automatic fallback to generic template for custom pages

### **4. Performance**
- **Faster Execution**: File operations instead of string building
- **Smaller Memory**: No large embedded strings in module
- **Efficient Copying**: Direct file operations for static content

## 🚀 **Usage Examples**

### **Basic Usage**
```powershell
New-StartBootstrapPodeApp -ProjectName "MyApp" -ProjectTitle "My Application"
```

### **Custom Pages with Automatic Templates**
```powershell
New-StartBootstrapPodeApp -ProjectName "Dashboard" `
                         -Pages @("dashboard", "analytics", "reports", "settings")
```
*Note: Pages without specific templates automatically use the generic template*

### **Business Website**
```powershell
New-StartBootstrapPodeApp -ProjectName "CompanyWebsite" `
                         -ProjectTitle "ACME Corporation" `
                         -Pages @("home", "about", "services", "portfolio", "contact")
```

## 🔄 **Migration from v1.x**

### **For End Users**
- **No Breaking Changes**: Same cmdlet interface
- **Enhanced Functionality**: Better results with more features
- **Automatic Updates**: Existing functionality works the same

### **For Developers/Maintainers**
- **Template Editing**: Modify files in `Templates/` directory instead of embedded strings
- **Easy Testing**: Test template changes without module recompilation
- **Clear Structure**: Understand and modify templates easily

## 📦 **What's Included**

### **Pre-built Templates**
- **Server Configuration**: Complete Pode server setup with Handlebars
- **View System**: Bootstrap 5 responsive templates
- **Navigation**: Dynamic navbar generation
- **Pages**: Home, About, Services, Contact + Generic fallback
- **Assets**: Custom CSS/JS with Bootstrap integration
- **Modules**: Handlebars.NET assembly for advanced templating

### **Generated Features**
- **Responsive Design**: Mobile-first Bootstrap 5 layouts
- **Professional Styling**: Clean, modern appearance (no hover effects on cards)
- **API Endpoints**: Health check and info endpoints
- **Error Handling**: Comprehensive error logging
- **Documentation**: Auto-generated README files

## 🛠️ **Development Workflow**

### **Adding New Templates**
1. Create template file in appropriate `Templates/` subdirectory
2. Use placeholders like `{{PROJECT_TITLE}}` for dynamic content
3. Test with module (no code changes needed)

### **Modifying Existing Templates**
1. Edit template files directly
2. Test changes immediately
3. No module recompilation required

### **Adding Binary Files**
1. Place files in `Templates/modules/` or appropriate subdirectory
2. Files are copied exactly as-is during project generation

## 🎉 **Result**

The new template-based architecture provides:
- ✅ **Better maintainability** through separated concerns
- ✅ **Full binary file support** including DLLs and assemblies  
- ✅ **Easier customization** through external template files
- ✅ **Professional results** with correct styling and no unwanted effects
- ✅ **Extensible design** for future enhancements

This represents a **major architectural improvement** while maintaining backward compatibility for end users!
