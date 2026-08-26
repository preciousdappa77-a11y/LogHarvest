<#
.SYNOPSIS
    LogHarvest - Stage 7: File Operations & Report Output

.DESCRIPTION
    Extends Get-LogSummary to produce real output: archives the
    processed CSV with a timestamped filename, and exports the
    Severity summary as both a CSV and an HTML report.

.NOTES
    Requires Archive\ and Reports\ folders to exist relative to
    wherever this script is run from. Create them first with:
        New-Item -ItemType Directory -Path "Archive" -Force | Out-Null
        New-Item -ItemType Directory -Path "Reports" -Force | Out-Null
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
        # Import and aggregate
        $logs = Import-Csv -Path $Path -ErrorAction Stop
        $summary = $logs | Group-Object Severity

        # Build a timestamped archive filename
        $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
        $archiveName = "applog_$timestamp.csv"

        # Archive the original file, then write out both report formats
        Move-Item -Path $Path -Destination "Archive\$archiveName"
        $summary | Export-Csv -Path "Reports\summary.csv" -NoTypeInformation
        $summary | ConvertTo-Html -Title "Log Summary" | Out-File "Reports\summary.html"

        # Output the summary so callers/pipeline can still use it
        $summary
    }
    catch {
        Write-Warning "Failed to process '$Path': $($_.Exception.Message)"
    }
}

# --- Example usage ---
New-Item -ItemType Directory -Path "Archive" -Force | Out-Null
New-Item -ItemType Directory -Path "Reports" -Force | Out-Null

$csvPath = (Get-Item "applog.csv").FullName
Get-LogSummary -Path $csvPath
