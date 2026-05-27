# Download folder auto-organize and backup script
# Function: Organize files by type, backup important files

param(
    [string]$DownloadsPath = "$env:USERPROFILE\Downloads",
    [string]$BackupPath = "$env:USERPROFILE\Downloads_Backup",
    [switch]$DryRun = $false
)

# File type classification configuration
$FileCategories = @{
    "Documents" = @(
        ".doc", ".docx", ".pdf", ".txt", ".rtf", ".odt", ".xls", ".xlsx", 
        ".ppt", ".pptx", ".csv", ".md", ".tex", ".epub", ".mobi"
    )
    "Images" = @(
        ".jpg", ".jpeg", ".png", ".gif", ".bmp", ".tiff", ".svg", ".webp", 
        ".ico", ".psd", ".ai", ".raw", ".heic"
    )
    "Archives" = @(
        ".zip", ".rar", ".7z", ".tar", ".gz", ".bz2", ".xz", ".iso", ".dmg"
    )
    "Executables" = @(
        ".exe", ".msi", ".bat", ".cmd", ".sh", ".ps1", ".app", ".deb", ".rpm"
    )
    "Audio" = @(
        ".mp3", ".wav", ".flac", ".aac", ".ogg", ".wma", ".m4a", ".opus"
    )
    "Video" = @(
        ".mp4", ".avi", ".mkv", ".mov", ".wmv", ".flv", ".webm", ".m4v", ".mpg", ".mpeg"
    )
    "Code" = @(
        ".py", ".js", ".ts", ".java", ".c", ".cpp", ".h", ".hpp", ".cs", ".php",
        ".rb", ".go", ".rs", ".swift", ".kt", ".scala", ".html", ".css", ".scss",
        ".json", ".xml", ".yaml", ".yml", ".toml", ".ini", ".cfg", ".conf",
        ".sql", ".db", ".sqlite", ".mdb"
    )
    "Design" = @(
        ".fig", ".sketch", ".xd", ".indd", ".ai", ".eps", ".cdr"
    )
    "Data" = @(
        ".csv", ".json", ".xml", ".yaml", ".yml", ".toml", ".dat", ".log"
    )
}

# Important file patterns (for backup)
$ImportantPatterns = @(
    "*key*", "*secret*", "*password*", "*credential*", "*token*",
    "*config*", "*setting*", "*.env", "*.pem", "*.crt", "*.cer",
    "*.key", "*.p12", "*.pfx", "*.jks", "*.keystore"
)

# Important file extensions
$ImportantExtensions = @(
    ".doc", ".docx", ".pdf", ".txt", ".xls", ".xlsx", ".ppt", ".pptx",
    ".csv", ".md", ".json", ".xml", ".yaml", ".yml", ".ini", ".cfg",
    ".conf", ".env", ".pem", ".crt", ".key", ".p12", ".pfx"
)

# Create directory if it doesn't exist
function Ensure-Directory {
    param([string]$Path)
    if (-not (Test-Path $Path)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
        Write-Host "Created directory: $Path" -ForegroundColor Green
    }
}

# Get file category
function Get-FileCategory {
    param([string]$Extension)
    
    foreach ($category in $FileCategories.Keys) {
        if ($FileCategories[$category] -contains $Extension.ToLower()) {
            return $category
        }
    }
    return "Others"
}

# Check if file is important
function Test-ImportantFile {
    param([string]$FileName, [string]$Extension)
    
    # Check extension
    if ($ImportantExtensions -contains $Extension.ToLower()) {
        return $true
    }
    
    # Check filename patterns
    foreach ($pattern in $ImportantPatterns) {
        if ($FileName -like $pattern) {
            return $true
        }
    }
    
    return $false
}

# Main function
function Start-Organize {
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Download Folder Auto-Organize Tool" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    
    # Check if download folder exists
    if (-not (Test-Path $DownloadsPath)) {
        Write-Host "Error: Downloads folder does not exist: $DownloadsPath" -ForegroundColor Red
        return
    }
    
    # Create backup directory with timestamp
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $BackupDir = Join-Path $BackupPath "Backup_$timestamp"
    
    # Get all files
    $files = Get-ChildItem -Path $DownloadsPath -File | Where-Object {
        $_.Name -ne "desktop.ini"
    }
    
    Write-Host "Found $($files.Count) files to process" -ForegroundColor Yellow
    Write-Host ""
    
    # Statistics
    $stats = @{
        Moved = 0
        BackedUp = 0
        Skipped = 0
        Errors = 0
    }
    
    # Process each file
    foreach ($file in $files) {
        try {
            $extension = $file.Extension.ToLower()
            $category = Get-FileCategory -Extension $extension
            $isImportant = Test-ImportantFile -FileName $file.Name -Extension $extension
            
            # Create category directory
            $categoryPath = Join-Path $DownloadsPath $category
            Ensure-Directory -Path $categoryPath
            
            # Destination path
            $destPath = Join-Path $categoryPath $file.Name
            
            # Handle filename conflicts
            $counter = 1
            $baseName = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)
            while (Test-Path $destPath) {
                $destPath = Join-Path $categoryPath "$baseName`_$counter$extension"
                $counter++
            }
            
            if ($DryRun) {
                Write-Host "[DRY RUN] Move: $($file.Name) -> $category/" -ForegroundColor Gray
                if ($isImportant) {
                    Write-Host "[DRY RUN] Backup: $($file.Name) -> Backup_$timestamp/" -ForegroundColor Magenta
                }
            } else {
                # Move file to category directory
                Move-Item -Path $file.FullName -Destination $destPath -Force
                Write-Host "Move: $($file.Name) -> $category/" -ForegroundColor Green
                $stats.Moved++
                
                # Backup important files
                if ($isImportant) {
                    Ensure-Directory -Path $BackupDir
                    $backupDest = Join-Path $BackupDir $file.Name
                    
                    # Handle backup filename conflicts
                    $backupCounter = 1
                    while (Test-Path $backupDest) {
                        $backupDest = Join-Path $BackupDir "$baseName`_$backupCounter$extension"
                        $backupCounter++
                    }
                    
                    Copy-Item -Path $destPath -Destination $backupDest -Force
                    Write-Host "Backup: $($file.Name) -> Backup_$timestamp/" -ForegroundColor Magenta
                    $stats.BackedUp++
                }
            }
        }
        catch {
            Write-Host "Error processing file $($file.Name): $_" -ForegroundColor Red
            $stats.Errors++
        }
    }
    
    # Display statistics
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Processing Complete!" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Files moved: $($stats.Moved)" -ForegroundColor Green
    Write-Host "Files backed up: $($stats.BackedUp)" -ForegroundColor Magenta
    Write-Host "Files skipped: $($stats.Skipped)" -ForegroundColor Yellow
    Write-Host "Errors: $($stats.Errors)" -ForegroundColor Red
    
    if (-not $DryRun -and $stats.BackedUp -gt 0) {
        Write-Host ""
        Write-Host "Backup location: $BackupDir" -ForegroundColor Cyan
    }
    
    # Display category statistics
    Write-Host ""
    Write-Host "Category Statistics:" -ForegroundColor Yellow
    foreach ($category in $FileCategories.Keys) {
        $categoryPath = Join-Path $DownloadsPath $category
        if (Test-Path $categoryPath) {
            $count = (Get-ChildItem -Path $categoryPath -File).Count
            if ($count -gt 0) {
                Write-Host "  $category`: $count files" -ForegroundColor White
            }
        }
    }
    
    # Check Others folder
    $othersPath = Join-Path $DownloadsPath "Others"
    if (Test-Path $othersPath) {
        $othersCount = (Get-ChildItem -Path $othersPath -File).Count
        if ($othersCount -gt 0) {
            Write-Host "  Others: $othersCount files" -ForegroundColor White
        }
    }
}

# Execute main function
Start-Organize