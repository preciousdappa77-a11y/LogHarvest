<#
.SYNOPSIS
    LogHarvest - Stage 8: Modules

.DESCRIPTION
    Packages Get-LogSummary into a proper PowerShell module (.psm1)
    so it can be imported and reused across sessions, instead of
    being redefined manually each time.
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

# Explicitly control what's importable from this module
Export-ModuleMember -Function Get-LogSummary
