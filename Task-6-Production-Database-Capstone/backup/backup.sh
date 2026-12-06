
# TASK 6: Database Backup Script
# Database: saas_management

$Database = "saas_management"

$BackupDirectory = Join-Path $PSScriptRoot "backups"

$DefaultsFile = Join-Path $env:USERPROFILE ".my.cnf"

$DumpCommand = (Get-Command mysqldump -ErrorAction Stop).Source

# Check MySQL credentials file
if (!(Test-Path $DefaultsFile)) {
    throw "MySQL credentials file not found: $DefaultsFile"
}

# Create backup directory
if (!(Test-Path $BackupDirectory)) {
    New-Item -ItemType Directory -Path $BackupDirectory | Out-Null
}

# Generate timestamp
$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

$BackupFile = Join-Path $BackupDirectory "$Database`_$Timestamp.sql"

Write-Host "Starting database backup..."

# Export database
& $DumpCommand `
    "--defaults-extra-file=$DefaultsFile" `
    "--single-transaction" `
    "--routines" `
    "--triggers" `
    "--events" `
    "--databases" `
    $Database `
    "--result-file=$BackupFile"

if ($LASTEXITCODE -ne 0) {
    Remove-Item $BackupFile -ErrorAction SilentlyContinue
    throw "Database backup failed."
}

Write-Host "Backup completed successfully!"
Write-Host "Backup location: $BackupFile"

# Delete backups older than 30 days
Get-ChildItem $BackupDirectory -Filter "*.sql" |
    Where-Object {
        $_.LastWriteTime -lt (Get-Date).AddDays(-30)
    } |
    Remove-Item -Force

Write-Host "Backup retention cleanup completed."
