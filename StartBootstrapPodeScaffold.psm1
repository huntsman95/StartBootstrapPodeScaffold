# Start Bootstrap Pode Scaffold Module

<#
.SYNOPSIS
    A PowerShell module to generate Start Bootstrap themed Pode web application scaffolding
    
.DESCRIPTION
    This module provides cmdlets to create a complete Pode web application structure
    with Start Bootstrap theming, using template files for maintainability.
#>

# Import required assemblies and modules
if (Get-Module -Name 'Pode' -ListAvailable) {
    Write-Verbose "Pode module is available"
} else {
    Write-Warning "Pode module is not installed. Install it using: Install-Module -Name Pode"
}

function New-StartBootstrapPodeApp {
    <#
    .SYNOPSIS
        Creates a new Start Bootstrap themed Pode web application
        
    .DESCRIPTION
        Generates a complete Pode web application structure with Start Bootstrap theming,
        using template files for better maintainability and support for binary files
        
    .PARAMETER ProjectName
        The name of the project/application
        
    .PARAMETER ProjectTitle
        The display title for the application (defaults to ProjectName)
        
    .PARAMETER ProjectDescription
        A brief description of the project
        
    .PARAMETER Author
        The author of the project
        
    .PARAMETER OutputPath
        The path where the project should be created (defaults to current directory)
        
    .PARAMETER Port
        The port number for the web server (defaults to 8080)
        
    .PARAMETER IncludeHandlebars
        Whether to include Handlebars.NET support (defaults to true)
        
    .PARAMETER Pages
        Array of page names to create (defaults to common pages)
        
    .EXAMPLE
        New-StartBootstrapPodeApp -ProjectName "MyWebApp" -ProjectTitle "My Web Application" -Author "John Doe"
        
    .EXAMPLE
        New-StartBootstrapPodeApp -ProjectName "DashboardApp" -ProjectDescription "Analytics Dashboard" -Port 3000 -Pages @("dashboard", "reports", "settings")
    #>
    
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ProjectName,
        
        [Parameter(Mandatory = $false)]
        [string]$ProjectTitle,
        
        [Parameter(Mandatory = $false)]
        [string]$ProjectDescription = "A web application built with Pode and Start Bootstrap",
        
        [Parameter(Mandatory = $false)]
        [string]$Author = $env:USERNAME,
        
        [Parameter(Mandatory = $false)]
        [string]$OutputPath = (Get-Location).Path,
        
        [Parameter(Mandatory = $false)]
        [int]$Port = 8080,
        
        [Parameter(Mandatory = $false)]
        [bool]$IncludeHandlebars = $true,
        
        [Parameter(Mandatory = $false)]
        [string[]]$Pages = @("home", "about", "contact", "services")
    )
    
    # Get module path to locate templates
    $ModulePath = $PSScriptRoot
    $TemplatePath = Join-Path $ModulePath "Templates"
    
    if (-not (Test-Path $TemplatePath)) {
        throw "Template directory not found at: $TemplatePath"
    }
    
    # Set default project title if not provided
    if (-not $ProjectTitle) {
        $ProjectTitle = $ProjectName
    }
    
    # Create project directory
    $ProjectPath = Join-Path $OutputPath $ProjectName
    
    if (Test-Path $ProjectPath) {
        $response = Read-Host "Directory '$ProjectPath' already exists. Overwrite? (y/N)"
        if ($response -ne 'y' -and $response -ne 'Y') {
            Write-Host "Operation cancelled." -ForegroundColor Yellow
            return
        }
        Remove-Item -Path $ProjectPath -Recurse -Force
    }
    
    Write-Host "Creating new Start Bootstrap Pode application: $ProjectName" -ForegroundColor Green
    New-Item -Path $ProjectPath -ItemType Directory -Force | Out-Null
    
    # Create directory structure
    $directories = @(
        "views",
        "views/shared", 
        "public",
        "public/css",
        "public/js",
        "public/assets",
        "modules"
    )
    
    foreach ($dir in $directories) {
        $dirPath = Join-Path $ProjectPath $dir
        New-Item -Path $dirPath -ItemType Directory -Force | Out-Null
        Write-Verbose "Created directory: $dir"
    }
    
    # Copy static template files and directories
    Copy-TemplateFiles -TemplatePath $TemplatePath -ProjectPath $ProjectPath -IncludeHandlebars $IncludeHandlebars
    
    # Process template files with replacements
    $replacements = @{
        "{{PROJECT_NAME}}" = $ProjectName
        "{{PROJECT_NAME_LOWER}}" = $ProjectName.ToLower() -replace '[^a-z0-9\-]', '-'
        "{{PROJECT_TITLE}}" = $ProjectTitle
        "{{PROJECT_DESCRIPTION}}" = $ProjectDescription
        "{{AUTHOR}}" = $Author
        "{{PORT}}" = $Port.ToString()
    }
    
    # Process server.ps1
    Build-ServerFile -ProjectPath $ProjectPath -TemplatePath $TemplatePath -Replacements $replacements -Pages $Pages -IncludeHandlebars $IncludeHandlebars
    
    # Process package.json
    Build-PackageJson -ProjectPath $ProjectPath -TemplatePath $TemplatePath -Replacements $replacements
    
    # Process README.md
    Build-ReadmeFile -ProjectPath $ProjectPath -TemplatePath $TemplatePath -Replacements $replacements
    
    # Process view templates
    Build-ViewTemplates -ProjectPath $ProjectPath -TemplatePath $TemplatePath -Replacements $replacements -Pages $Pages
    
    Write-Host "`nStart Bootstrap Pode application '$ProjectName' created successfully!" -ForegroundColor Green
    Write-Host "Location: $ProjectPath" -ForegroundColor Cyan
    Write-Host "`nTo start the application:" -ForegroundColor Yellow
    Write-Host "  cd '$ProjectPath'" -ForegroundColor Gray
    Write-Host "  pwsh -File server.ps1" -ForegroundColor Gray
    Write-Host "`nThen open your browser to: http://localhost:$Port" -ForegroundColor Yellow
}

function Copy-TemplateFiles {
    param($TemplatePath, $ProjectPath, $IncludeHandlebars)
    
    # Copy static assets
    $staticPaths = @(
        @{Source = "public\css\styles.css"; Dest = "public\css\styles.css"},
        @{Source = "public\js\scripts.js"; Dest = "public\js\scripts.js"}
    )
    
    foreach ($item in $staticPaths) {
        $sourcePath = Join-Path $TemplatePath $item.Source
        $destPath = Join-Path $ProjectPath $item.Dest
        if (Test-Path $sourcePath) {
            Copy-Item -Path $sourcePath -Destination $destPath -Force
            Write-Verbose "Copied: $($item.Source)"
        }
    }
    
    # Copy modules if Handlebars is included
    if ($IncludeHandlebars) {
        $modulesSource = Join-Path $TemplatePath "modules"
        $modulesDest = Join-Path $ProjectPath "modules"
        if (Test-Path $modulesSource) {
            # Copy contents of modules directory, not the directory itself
            Get-ChildItem -Path $modulesSource -Recurse | ForEach-Object {
                $relativePath = $_.FullName.Substring($modulesSource.Length + 1)
                $destPath = Join-Path $modulesDest $relativePath
                $destDir = Split-Path $destPath -Parent
                
                if (-not (Test-Path $destDir)) {
                    New-Item -Path $destDir -ItemType Directory -Force | Out-Null
                }
                
                if (-not $_.PSIsContainer) {
                    Copy-Item -Path $_.FullName -Destination $destPath -Force
                }
            }
            Write-Verbose "Copied modules directory including Handlebars.NET assembly"
        }
    }
    
    # Create placeholder favicon
    $faviconPath = Join-Path $ProjectPath "public" "assets" "favicon.ico"
    New-Item -Path $faviconPath -ItemType File -Force | Out-Null
}

function Build-ServerFile {
    param($ProjectPath, $TemplatePath, $Replacements, $Pages, $IncludeHandlebars)
    
    $serverTemplatePath = Join-Path $TemplatePath "server.ps1"
    $serverContent = Get-Content -Path $serverTemplatePath -Raw
    
    # Build the handlebars import section
    $handlebarsImport = ""
    if ($IncludeHandlebars) {
        $handlebarsImport = @"
# Import Handlebars.Net assembly (if available)
try {
    Import-Module ".\modules\Handlebars\Handlebars.dll" -ErrorAction SilentlyContinue
    Write-Host "Handlebars.Net assembly loaded successfully" -ForegroundColor Green
} catch {
    Write-Warning "Handlebars.Net assembly not found. Using basic view engine."
}
"@
    }
    
    # Build the view engine section
    $viewEngine = ""
    if ($IncludeHandlebars) {
        $viewEngine = Build-HandlebarsViewEngine
    } else {
        $viewEngine = @"
    # Set the view engine to use built-in Pode engine
    Set-PodeViewEngine -Type Html
"@
    }
    
    # Build the routes section
    $routesSection = Build-RoutesSection -Pages $Pages -ProjectTitle $Replacements["{{PROJECT_TITLE}}"]
    
    # Apply all replacements
    $serverContent = $serverContent -replace "{{HANDLEBARS_IMPORT}}", $handlebarsImport
    $serverContent = $serverContent -replace "{{VIEW_ENGINE}}", $viewEngine
    $serverContent = $serverContent -replace "{{ROUTES}}", $routesSection
    
    # Apply the general replacements
    foreach ($key in $Replacements.Keys) {
        $serverContent = $serverContent -replace [regex]::Escape($key), $Replacements[$key]
    }
    
    $serverPath = Join-Path $ProjectPath "server.ps1"
    Set-Content -Path $serverPath -Value $serverContent -Encoding UTF8
}

function Build-HandlebarsViewEngine {
    # Build this as a simple string to avoid any variable substitution issues
    $lines = @(
        "    # Set the view engine to use Handlebars.Net",
        "    Set-PodeViewEngine -Type Handlebars -Extension hbs -ScriptBlock {",
        "        param(`$path, `$data)",
        "        ",
        "        try {",
        "            # Function to register Handlebars templates (partials)",
        "            function Register-HandlebarsTemplate {",
        "                param (",
        "                    `$Name,",
        "                    `$TemplatePath",
        "                )",
        "                `$TemplateData = Get-Content -Path `$TemplatePath -Raw",
        "                [HandlebarsDotNet.Handlebars]::RegisterTemplate(`$Name, `$TemplateData)",
        "            }",
        "",
        "            # Register all shared templates as partials",
        "            `$viewsPath = Split-Path `$path -Parent",
        "            `$sharedPath = Join-Path `$viewsPath 'shared'",
        "            if (Test-Path `$sharedPath) {",
        "                `$hbsFiles = Get-ChildItem -Path `$sharedPath -Filter '*.hbs'",
        "                foreach (`$hbsFile in `$hbsFiles) {",
        "                    `$templateName = `$hbsFile.BaseName",
        "                    `$templatePath = `$hbsFile.FullName", 
        "                    Register-HandlebarsTemplate -Name `$templateName -TemplatePath `$templatePath",
        "                }",
        "            }",
        "",
        "            # Register the 'eq' helper for equality comparisons",
        "            [HandlebarsDotNet.Handlebars]::RegisterHelper(`"eq`", ",
        "                [HandlebarsDotNet.HandlebarsBlockHelper]({",
        "                    [CmdletBinding()]",
        "                    param (",
        "                        [Parameter()]",
        "                        `$output,",
        "                        `$options,",
        "                        `$context,",
        "                        `$arguments",
        "                    )",
        "                    `$left = `$arguments[0]",
        "                    `$right = `$arguments[1]",
        "                    if (`$left -eq `$right) {",
        "                        `$options.Template([ref]`$output, [ref]`$context)",
        "                    } else {",
        "                        `$options.Inverse([ref]`$output, [ref]`$context)",
        "                    }",
        "                })",
        "            )",
        "",
        "            # Read and compile the template",
        "            `$template = Get-Content -Path `$path -Raw -Force",
        "            `$compiledTemplate = [HandlebarsDotNet.Handlebars]::Compile(`$template)",
        "            ",
        "            # Render with data",
        "            return `$compiledTemplate.Invoke(`$data)",
        "",
        "        } catch {",
        "            `$errorMsg = `$Error[0].Exception.Message",
        "            Write-Error `"Template rendering error: `$errorMsg`"",
        "            return `"<h1>Template Error</h1><p>`$errorMsg</p>`"",
        "        }",
        "    }"
    )
    
    return $lines -join "`n"
}

function Build-RoutesSection {
    param($Pages, $ProjectTitle)
    
    $routes = @()
    
    foreach ($page in $Pages) {
        $routePath = if ($page -eq "home") { "/" } else { "/$page" }
        $pageTitle = (Get-Culture).TextInfo.ToTitleCase($page)
        
        $route = @"
    
    # $pageTitle page route
    Add-PodeRoute -Method Get -Path '$routePath' -ScriptBlock {
        Write-PodeViewResponse -Path '$page' -Data @{
            pageTitle = "$pageTitle"
            currentPage = "$page"
            currentYear = (Get-Date).Year
            version = "1.0.0"
            projectTitle = "$ProjectTitle"
        }
    }
"@
        $routes += $route
    }
    
    return $routes -join ""
}

function Build-PackageJson {
    param($ProjectPath, $TemplatePath, $Replacements)
    
    $packageTemplatePath = Join-Path $TemplatePath "package.json"
    $packageContent = Get-Content -Path $packageTemplatePath -Raw
    
    foreach ($key in $Replacements.Keys) {
        $packageContent = $packageContent -replace [regex]::Escape($key), $Replacements[$key]
    }
    
    $packagePath = Join-Path $ProjectPath "package.json"
    Set-Content -Path $packagePath -Value $packageContent -Encoding UTF8
}

function Build-ReadmeFile {
    param($ProjectPath, $TemplatePath, $Replacements)
    
    $readmeTemplatePath = Join-Path $TemplatePath "README.md"
    $readmeContent = Get-Content -Path $readmeTemplatePath -Raw
    
    foreach ($key in $Replacements.Keys) {
        $readmeContent = $readmeContent -replace [regex]::Escape($key), $Replacements[$key]
    }
    
    $readmePath = Join-Path $ProjectPath "README.md"
    Set-Content -Path $readmePath -Value $readmeContent -Encoding UTF8
}

function Build-ViewTemplates {
    param($ProjectPath, $TemplatePath, $Replacements, $Pages)
    
    # Process shared templates first
    $sharedTemplates = @("layout.hbs", "head.hbs", "footer.hbs", "scripts.hbs")
    foreach ($template in $sharedTemplates) {
        $templateSourcePath = Join-Path $TemplatePath "views" "shared" $template
        $templateDestPath = Join-Path $ProjectPath "views" "shared" $template
        
        Write-Verbose "Processing shared template: $template"
        
        if (Test-Path $templateSourcePath) {
            try {
                $content = Get-Content -Path $templateSourcePath -Raw -ErrorAction Stop
                foreach ($key in $Replacements.Keys) {
                    $content = $content -replace [regex]::Escape($key), $Replacements[$key]
                }
                Set-Content -Path $templateDestPath -Value $content -Encoding UTF8 -ErrorAction Stop
                Write-Verbose "Successfully processed: $template"
            } catch {
                Write-Warning "Failed to process template $template`: $($_.Exception.Message)"
            }
        } else {
            Write-Warning "Template file not found: $templateSourcePath"
        }
    }
    
    # Process navbar with dynamic menu items
    Build-NavbarTemplate -ProjectPath $ProjectPath -TemplatePath $TemplatePath -Replacements $Replacements -Pages $Pages
    
    # Process page templates
    foreach ($page in $Pages) {
        $specificTemplatePath = Join-Path $TemplatePath "views" "$page.hbs"
        $genericTemplatePath = Join-Path $TemplatePath "views" "generic.hbs"
        $destPath = Join-Path $ProjectPath "views" "$page.hbs"
        
        Write-Verbose "Processing page template: $page"
        
        if (Test-Path $specificTemplatePath) {
            # Use specific template
            $content = Get-Content -Path $specificTemplatePath -Raw
            Write-Verbose "Using specific template for: $page"
        } elseif (Test-Path $genericTemplatePath) {
            # Use generic template
            $content = Get-Content -Path $genericTemplatePath -Raw
            $content = $content -replace "{{PAGE_NAME}}", (Get-Culture).TextInfo.ToTitleCase($page)
            Write-Verbose "Using generic template for: $page"
        } else {
            # Create a basic template
            $pageTitle = (Get-Culture).TextInfo.ToTitleCase($page)
            $content = @"
{{#> layout}}
<div class="container-fluid px-4">
    <h1 class="mt-4">$pageTitle</h1>
    <div class="row">
        <div class="col-12">
            <div class="card mb-4">
                <div class="card-header">
                    <i class="fas fa-table me-1"></i>
                    $pageTitle Page
                </div>
                <div class="card-body">
                    <p>Welcome to the $pageTitle page.</p>
                    <p>This page was automatically generated by the Start Bootstrap Pode Scaffold.</p>
                </div>
            </div>
        </div>
    </div>
</div>
{{/layout}}
"@
            Write-Verbose "Created basic template for: $page"
        }
        
        # Apply replacements
        foreach ($key in $Replacements.Keys) {
            $content = $content -replace [regex]::Escape($key), $Replacements[$key]
        }
        
        Set-Content -Path $destPath -Value $content -Encoding UTF8
        Write-Verbose "Successfully created page: $page"
    }
}

function Build-NavbarTemplate {
    param($ProjectPath, $TemplatePath, $Replacements, $Pages)
    
    # Generate navigation menu items
    $navItems = @()
    foreach ($page in $Pages) {
        $pageTitle = (Get-Culture).TextInfo.ToTitleCase($page)
        $pageUrl = if ($page -eq "home") { "/" } else { "/$page" }
        
        $navItems += @"
                <li class="nav-item">
                    <a class="nav-link{{#eq currentPage '$page'}} active{{/eq}}" href="$pageUrl">$pageTitle</a>
                </li>
"@
    }
    
    $navbarTemplatePath = Join-Path $TemplatePath "views" "shared" "navbar.hbs"
    $navbarDestPath = Join-Path $ProjectPath "views" "shared" "navbar.hbs"
    
    if (Test-Path $navbarTemplatePath) {
        $content = Get-Content -Path $navbarTemplatePath -Raw
        $content = $content -replace "{{NAVBAR_ITEMS}}", ($navItems -join "`n")
        
        foreach ($key in $Replacements.Keys) {
            $content = $content -replace [regex]::Escape($key), $Replacements[$key]
        }
        
        Set-Content -Path $navbarDestPath -Value $content -Encoding UTF8
        Write-Verbose "Successfully processed navbar template"
    }
}

# Export the main function
Export-ModuleMember -Function New-StartBootstrapPodeApp
