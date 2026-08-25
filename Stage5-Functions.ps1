<#
.SYNOPSIS
    LogHarvest - Stage 5: Functions

.DESCRIPTION
    Wraps the CSV import + Severity aggregation logic from Stage 4
    into a reusable function, Get-LogSummary, following PowerShell's
    Verb-Noun naming convention.
#>

function Get-LogSummary {
    param(
        [string]$Path
    )

    # Import the CSV into objects
    $logs = Import-Csv -Path $Path

    # Group by Severity and output the result (no Write-Host - let it
    # flow through the pipeline naturally so callers can reuse it)
    $logs | Group-Object Severity
}

# --- Example usage ---
$csvPath = (Get-Item "applog.csv").FullName
Get-LogSummary -Path $csvPath
