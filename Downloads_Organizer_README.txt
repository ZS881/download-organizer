========================================
Download Folder Auto-Organize Tool
========================================

Created Scripts:
1. organize_downloads_en.ps1 - Main organize script
2. run_organize.bat - Easy-to-use batch file
3. setup_scheduled_task.ps1 - Setup automatic daily run

How to Use:
-----------

1. Manual Run:
   - Double-click "run_organize.bat"
   - Choose option 1 to run organize
   - Choose option 2 for preview only (dry run)

2. Setup Automatic Daily Run:
   - Right-click PowerShell and select "Run as Administrator"
   - Run: powershell -ExecutionPolicy Bypass -File "C:\Users\18485\setup_scheduled_task.ps1"
   - This will create a daily task at 9:00 AM

3. Change Schedule Time:
   - Edit setup_scheduled_task.ps1
   - Change $Time parameter (e.g., "14:30" for 2:30 PM)

File Categories:
----------------
- Documents: .doc, .docx, .pdf, .txt, .xls, .xlsx, .ppt, .pptx, etc.
- Images: .jpg, .png, .gif, .bmp, .svg, etc.
- Archives: .zip, .rar, .7z, .tar, .gz, etc.
- Executables: .exe, .msi, .bat, .cmd, etc.
- Audio: .mp3, .wav, .flac, etc.
- Video: .mp4, .avi, .mkv, etc.
- Code: .py, .js, .java, .html, .css, etc.
- Others: All other files

Important Files Backup:
-----------------------
The script automatically backs up files that:
- Have important extensions (.doc, .pdf, .txt, .xls, etc.)
- Have names containing: key, secret, password, config, etc.

Backup Location:
----------------
C:\Users\18485\Downloads_Backup\Backup_[timestamp]

Statistics:
-----------
- Files moved: 76
- Files backed up: 16
- Categories created: 6 (Documents, Images, Archives, Executables, Data, Others)

========================================