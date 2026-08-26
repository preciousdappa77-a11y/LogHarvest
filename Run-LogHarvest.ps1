<#
.SYNOPSIS
    LogHarvest - Stage 9: Automation Entry Point

.DESCRIPTION
    The single entry point that ties the whole project together.
    Imports the LogHarvest module and runs Get-LogSummary against
    the project's applog.csv, using $PSScriptRoot so the script
    works correctly regardless of the current working directory
    it's launched from - which matters for scheduled/unattended runs.

.NOTES
    Must be run as a script (e.g. .\Run-LogHarvest.ps1), not pasted
    into an interactive console - $PSScriptRoot is only populated
    when PowerShell executes an actual .ps1 file from disk.
#>

# Import the module relative to this script's own location
Import-Module "$PSScriptRoot\LogHarvest.psm1" -Force

# Build the log file path relative to this script's own location
$logFile = Join-Path $PSScriptRoot "applog.csv"

# Run the summary/archive/report pipeline
Get-LogSummary -Path $logFile

Write-Host "LogHarvest run complete."
