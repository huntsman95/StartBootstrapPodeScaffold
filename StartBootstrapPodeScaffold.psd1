@{
    # Module metadata
    RootModule = 'StartBootstrapPodeScaffold.psm1'
    ModuleVersion = '2.0.0'
    GUID = 'a1b2c3d4-e5f6-7890-ab12-cd34ef567890'
    Author = 'Start Bootstrap Pode Scaffold Generator'
    CompanyName = 'Unknown'
    Copyright = '(c) 2025. All rights reserved.'
    Description = 'A PowerShell module to generate Start Bootstrap themed Pode web application scaffolding'
    
    # Minimum version of PowerShell required
    PowerShellVersion = '5.1'
    
    # Functions to export from this module
    FunctionsToExport = @('New-StartBootstrapPodeApp')
    
    # Cmdlets to export from this module
    CmdletsToExport = @()
    
    # Variables to export from this module
    VariablesToExport = @()
    
    # Aliases to export from this module
    AliasesToExport = @()
    
    # Private data to pass to the module specified in RootModule/ModuleToProcess
    PrivateData = @{
        PSData = @{
            Tags = @('Pode', 'Bootstrap', 'Web', 'Scaffold', 'PowerShell')
            LicenseUri = ''
            ProjectUri = ''
            IconUri = ''
            ReleaseNotes = 'Initial release of Start Bootstrap Pode scaffolding module'
        }
    }
}
