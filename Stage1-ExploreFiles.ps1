<#
.SYNOPSIS
    LogHarvest - Stage 1: Variables, the Pipeline, and Object Filtering

.DESCRIPTION
    Sets up the project root path and demonstrates basic pipeline usage
    to list files (not directories) within the project folder.
#>

# Define the project root as a variable (avoid hardcoding paths downstream)
$projectRoot = "C:\Users\user\Desktop\powershell_project\project1_logharvest"

# Get only files (not folders) directly under the project root
$files = Get-ChildItem -Path $projectRoot -File

# Basic count check
Write-Host "Files found: $($files.Count)"

# Preview file names and sizes
$files | Select-Object Name, Length
