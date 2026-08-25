<#
.SYNOPSIS
    LogHarvest - Stage 3: Working with CSV & Objects

.DESCRIPTION
    Imports a CSV log file into PowerShell objects, filters rows by
    Severity, and reports the count and details of matching rows.
#>

# Resolve the CSV path (adjust as needed for your folder structure)
$csvPath = (Get-Item "applog.csv").FullName

# Import the CSV - each row becomes an object with properties matching column headers
$logs = Import-Csv -Path $csvPath

# Filter to only rows where Severity is "Error"
$errorLogs = $logs | Where-Object { $_.Severity -eq "Error" }

# Report the count, then display the matching rows
Write-Host "Error count: $($errorLogs.Count)"
$errorLogs | Format-Table -AutoSize
