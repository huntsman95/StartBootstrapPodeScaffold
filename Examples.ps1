# Example usage script for the Start Bootstrap Pode Scaffold module

# Import the module
Import-Module .\StartBootstrapPodeScaffold.psd1 -Force

# Example 1: Basic usage
Write-Host "Example 1: Creating a basic web application..." -ForegroundColor Green
New-StartBootstrapPodeApp -ProjectName "BasicWebApp" -ProjectTitle "Basic Web Application" -Author "Demo User"

# Example 2: Custom pages and port
Write-Host "`nExample 2: Creating a business website with custom pages..." -ForegroundColor Green
New-StartBootstrapPodeApp -ProjectName "BusinessSite" `
                         -ProjectTitle "ACME Business Solutions" `
                         -ProjectDescription "Professional business website" `
                         -Author "ACME Team" `
                         -Port 3000 `
                         -Pages @("home", "about", "services", "portfolio", "testimonials", "contact")

# Example 3: Dashboard application
Write-Host "`nExample 3: Creating a dashboard application..." -ForegroundColor Green
New-StartBootstrapPodeApp -ProjectName "AdminDashboard" `
                         -ProjectTitle "Admin Dashboard" `
                         -ProjectDescription "Administrative dashboard for data management" `
                         -Port 8090 `
                         -Pages @("dashboard", "users", "analytics", "reports", "settings")

Write-Host "`nAll examples created successfully!" -ForegroundColor Cyan
Write-Host "You can now navigate to each project directory and run:" -ForegroundColor Yellow
Write-Host "  pwsh -File server.ps1" -ForegroundColor Gray
