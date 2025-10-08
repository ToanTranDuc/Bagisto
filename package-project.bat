@echo off
echo ========================================
echo  BAO GOI SOURCE CODE BAGISTO
echo ========================================
echo.

REM Tao thu muc backup neu chua co
if not exist "D:\bagisto\backups" mkdir "D:\bagisto\backups"

REM Tao ten file voi ngay gio
set BACKUP_NAME=bagisto-2.3-%date:~-4,4%%date:~-7,2%%date:~-10,2%-%time:~0,2%%time:~3,2%%time:~6,2%
set BACKUP_NAME=%BACKUP_NAME: =0%

echo Dang nen source code...
echo Luu tai: D:\bagisto\backups\%BACKUP_NAME%.zip
echo.

REM Su dung PowerShell de nen file (loai tru vendor, node_modules, storage)
powershell -Command "& { ^
  $source = 'D:\bagisto\bagisto-2.3'; ^
  $destination = 'D:\bagisto\backups\%BACKUP_NAME%.zip'; ^
  $exclude = @('vendor', 'node_modules', 'storage\logs', 'storage\framework\cache', 'storage\framework\sessions', 'storage\framework\views', 'storage\debugbar', '.git'); ^
  Add-Type -AssemblyName System.IO.Compression.FileSystem; ^
  $compressionLevel = [System.IO.Compression.CompressionLevel]::Optimal; ^
  [System.IO.Compression.ZipFile]::CreateFromDirectory($source, $destination, $compressionLevel, $false) ^
}"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo  THANH CONG!
    echo ========================================
    echo.
    echo File da duoc nen: D:\bagisto\backups\%BACKUP_NAME%.zip
    echo.
    echo Ban co the gui file nay cho ban be qua:
    echo - Email (neu file nho hon 25MB)
    echo - Google Drive / Dropbox
    echo - WeTransfer (https://wetransfer.com)
    echo - USB / External drive
    echo.
    echo Luu y: Ban be can chay lenh sau khi giai nen:
    echo   1. composer install
    echo   2. npm install
    echo   3. Copy file .env va config database
    echo   4. php artisan key:generate
    echo   5. php artisan migrate --seed
    echo.
) else (
    echo.
    echo LOI: Khong the nen file!
    echo.
)

pause
