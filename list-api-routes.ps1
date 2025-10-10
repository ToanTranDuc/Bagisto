# Script liệt kê API routes không cần database
# Sử dụng parsing static để tránh load Laravel application

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " LIET KE TAT CA API ROUTES" -ForegroundColor Cyan  
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$apiRoutes = @()

# Tìm tất cả file routes trong Shop package
$shopApiFile = "packages\Webkul\Shop\src\Routes\api.php"

if (Test-Path $shopApiFile) {
    Write-Host "✓ Tim thay Shop API routes" -ForegroundColor Green
    
    $content = Get-Content $shopApiFile -Raw
    
    # Parse routes từ file
    $routes = $content | Select-String -Pattern "Route::(get|post|put|patch|delete|any)\s*\(\s*['\`"]([^'\`"]+)['\`"]" -AllMatches
    
    foreach ($match in $routes.Matches) {
        $method = $match.Groups[1].Value.ToUpper()
        $uri = $match.Groups[2].Value
        
        $apiRoutes += [PSCustomObject]@{
            Method = $method
            URI = "api/$uri"
            File = "Shop API"
        }
    }
}

# Tìm file admin API nếu có
$adminApiFile = "packages\Webkul\Admin\src\Routes\api.php"

if (Test-Path $adminApiFile) {
    Write-Host "✓ Tim thay Admin API routes" -ForegroundColor Green
    
    $content = Get-Content $adminApiFile -Raw
    
    $routes = $content | Select-String -Pattern "Route::(get|post|put|patch|delete|any)\s*\(\s*['\`"]([^'\`"]+)['\`"]" -AllMatches
    
    foreach ($match in $routes.Matches) {
        $method = $match.Groups[1].Value.ToUpper()
        $uri = $match.Groups[2].Value
        
        $apiRoutes += [PSCustomObject]@{
            Method = $method
            URI = "api/$uri"
            File = "Admin API"
        }
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " KET QUA: $($apiRoutes.Count) API ROUTES" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if ($apiRoutes.Count -gt 0) {
    $apiRoutes | Format-Table -AutoSize
    
    # Lưu vào file
    $apiRoutes | Export-Csv -Path "api-routes-list.csv" -NoTypeInformation -Encoding UTF8
    $apiRoutes | ConvertTo-Json | Out-File "api-routes-list.json" -Encoding UTF8
    
    Write-Host ""
    Write-Host "✓ Da luu ket qua vao:" -ForegroundColor Green
    Write-Host "  - api-routes-list.csv" -ForegroundColor White
    Write-Host "  - api-routes-list.json" -ForegroundColor White
} else {
    Write-Host "Khong tim thay API routes nao!" -ForegroundColor Yellow
    Write-Host "File can tim: $shopApiFile" -ForegroundColor White
}

Write-Host ""
