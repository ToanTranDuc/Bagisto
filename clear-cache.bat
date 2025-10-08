@echo off
echo Clearing all caches...
php artisan config:clear
php artisan cache:clear
php artisan view:clear
php artisan route:clear
composer dump-autoload
echo.
echo Done! Now restart server with: php artisan serve
pause
