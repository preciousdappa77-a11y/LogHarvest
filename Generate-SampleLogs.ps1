<#
.SYNOPSIS
    LogHarvest - Sample Data Generator

.DESCRIPTION
    Creates the SampleLogs folder (if missing) and generates a sample
    applog.csv file with mixed Info/Warning/Error entries, used as
    test data for Stage 3 onward.
#>

# Ensure the SampleLogs folder exists
New-Item -ItemType Directory -Path "SampleLogs" -Force | Out-Null

# Build sample log entries as an array of custom objects
$logs = @(
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:01:12"; Severity = "Info";    Message = "Application started successfully" }
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:02:45"; Severity = "Info";    Message = "User admin logged in" }
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:05:03"; Severity = "Warning"; Message = "Disk space below 20% on drive C:" }
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:10:22"; Severity = "Error";   Message = "Failed to connect to database server" }
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:11:00"; Severity = "Info";    Message = "Retrying database connection" }
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:11:15"; Severity = "Info";    Message = "Database connection restored" }
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:15:47"; Severity = "Warning"; Message = "High memory usage detected (85%)" }
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:20:10"; Severity = "Error";   Message = "Unhandled exception in module ReportGenerator" }
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:25:33"; Severity = "Info";    Message = "Scheduled backup completed" }
    [PSCustomObject]@{ Timestamp = "2026-08-25 08:30:59"; Severity = "Warning"; Message = "Log file size exceeds 50MB" }
)

# Write to CSV (NoTypeInformation omits the .NET type header line PowerShell normally adds)
$logs | Export-Csv -Path "SampleLogs\applog.csv" -NoTypeInformation
