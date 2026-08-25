# LogHarvest

A PowerShell automation project for scanning, filtering, aggregating, and reporting 
on log/CSV data — built incrementally while learning PowerShell, coming from a 
Python + data science background.

## Project Goal
Build a real, reusable tool that:
- Scans a folder of log/CSV files
- Filters and aggregates entries (e.g. by severity/category)
- Archives processed files
- Outputs a summary report (CSV + HTML)

## Progress Log

### Stage 1 — Variables & the Pipeline
Basic file filtering using `Get-ChildItem -File` and the pipeline.
See `Stage1-ExploreFiles.ps1`.

### Stage 2 — Cmdlets, Get-Help & Formatting Output
*(in progress)*
