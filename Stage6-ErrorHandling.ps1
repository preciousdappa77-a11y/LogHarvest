<#
.SYNOPSIS
    LogHarvest - Stage 6: Error Handling

.DESCRIPTION
    Hardens Get-LogSummary with validation and error handling:
    - Checks the file exists before attempting to process it (Test-Path)
    - Wraps the import/aggregation logic in try/catch, forcing
      Import-Csv to throw a terminating error via -ErrorAction Stop
    - Reports a clean warning instead of a raw exception on failure
#>

function Get-LogSummary {
    param(
        [string]$Path
    )

    # Validate the file exists before attempting anything
    if (-not (Test-Path $Path)) {
        Write-Warning "File not found: $Path"
        return
    }

    try {
        $logs = Import-Csv -Path $Path -ErrorAction Stop
        $logs | Group-Object Severity
    }
    catch {
        Write-Warning "Failed to process '$Path': $($_.Exception.Message)"
    }
}

# --- Example usage / tests ---

# Real file - should output grouped Severity counts
$csvPath = (Get-Item "applog.csv").FullName
Get-LogSummary -Path $csvPath

# Missing file - should show a clean warning, not a raw exception
Get-LogSummary -Path "doesnotexist.csv"
