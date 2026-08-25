<#
.SYNOPSIS
    LogHarvest - Stage 2: Cmdlets, Get-Help & Formatting Output

.DESCRIPTION
    Demonstrates using Get-Help to look up parameters, and chaining
    Sort-Object, Select-Object, and Format-Table to inspect files
    in a readable, sorted table view.
#>

# Define the project root as a variable
$projectRoot = "C:\Users\user\Desktop\powershell_project\project1_logharvest\samplelogs"

# --- Get-Help reference (for learning/documentation purposes) ---
# Get-Help Get-ChildItem -Parameter Recurse

# Get all files, sort by most recently modified, select key columns, display as table
Get-ChildItem -Path $projectRoot -File |
    Sort-Object LastWriteTime -Descending |
    Select-Object Name, LastWriteTime |
    Format-Table -AutoSize
