<#
.SYNOPSIS
    LogHarvest - Stage 4: Arrays & Hashtables

.DESCRIPTION
    Imports the CSV log file, then aggregates entry counts by Severity
    using a manually-built hashtable, and compares the result against
    the built-in Group-Object cmdlet.
#>

# Resolve the CSV path (adjust as needed for your folder structure)
$csvPath = (Get-Item "applog.csv").FullName

# Import the CSV
$logs = Import-Csv -Path $csvPath

# --- Manual aggregation using a hashtable ---
$counts = @{}   # empty hashtable

foreach ($log in $logs) {
    if ($counts.ContainsKey($log.Severity)) {
        $counts[$log.Severity]++
    } else {
        $counts[$log.Severity] = 1
    }
}

Write-Host "`n--- Manual hashtable counts ---"
$counts

# --- Same result using the built-in Group-Object cmdlet ---
Write-Host "`n--- Group-Object comparison ---"
$logs | Group-Object Severity
