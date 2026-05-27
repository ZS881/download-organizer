# Download Folder Auto-Organize Tool

A PowerShell script to automatically organize your download folder by file type and backup important files.

## Features

- Automatically organize files by type (Documents, Images, Archives, Executables, etc.)
- Backup important files (documents, config files, keys, etc.)
- Dry run mode to preview changes before applying
- Scheduled task setup for automatic daily organization
- Support for 50+ file extensions

## File Categories

| Category | Extensions |
|----------|------------|
| Documents | .doc, .docx, .pdf, .txt, .xls, .xlsx, .ppt, .pptx, .csv, .md |
| Images | .jpg, .jpeg, .png, .gif, .bmp, .tiff, .svg, .webp |
| Archives | .zip, .rar, .7z, .tar, .gz, .bz2, .xz, .iso |
| Executables | .exe, .msi, .bat, .cmd, .sh, .ps1 |
| Audio | .mp3, .wav, .flac, .aac, .ogg, .wma |
| Video | .mp4, .avi, .mkv, .mov, .wmv, .flv, .webm |
| Code | .py, .js, .ts, .java, .c, .cpp, .html, .css, .json, .xml |
| Others | All other file types |

## Important Files Backup

The script automatically backs up files that:
- Have important extensions (.doc, .pdf, .txt, .xls, .xlsx, .ppt, .pptx, etc.)
- Have names containing: key, secret, password, credential, token, config, setting, etc.

## Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/download-organizer.git
   ```

2. Or download the files directly

## Usage

### Manual Run

1. Double-click `run_organize.bat`
2. Choose option 1 to run organize
3. Choose option 2 for preview only (dry run)

### Setup Automatic Daily Run

1. Right-click PowerShell and select "Run as Administrator"
2. Run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File "setup_scheduled_task.ps1"
   ```
3. This will create a daily task at 9:00 AM

### Change Schedule Time

Edit `setup_scheduled_task.ps1` and change the `$Time` parameter:
```powershell
[string]$Time = "14:30"  # For 2:30 PM
```

## Script Files

- `organize_downloads_en.ps1` - Main organize script
- `run_organize.bat` - Easy-to-use batch file
- `setup_scheduled_task.ps1` - Setup automatic daily run

## Configuration

You can customize the script by editing `organize_downloads_en.ps1`:

- Change `$DownloadsPath` to organize a different folder
- Change `$BackupPath` to store backups in a different location
- Add or remove file extensions from `$FileCategories`
- Modify `$ImportantPatterns` and `$ImportantExtensions` for backup rules

## Backup Location

Default backup location: `C:\Users\<YourUsername>\Downloads_Backup\Backup_<timestamp>`

## Requirements

- Windows 10/11
- PowerShell 5.1 or later

## License

MIT License

## Contributing

Feel free to submit issues and enhancement requests!