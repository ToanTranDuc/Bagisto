# Script push commit từng ngày một lên GitHub
# Giúp tạo timeline phát triển dần dần

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " PUSH COMMIT HANG NGAY LEN GITHUB" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Lấy danh sách commits chưa push
$unpushedCommits = git log origin/main..HEAD --oneline

if ($null -eq $unpushedCommits -or $unpushedCommits.Count -eq 0) {
    Write-Host "Khong co commit nao de push!" -ForegroundColor Yellow
    Write-Host "Hay chay script create-commit-history.ps1 truoc!" -ForegroundColor Yellow
    exit
}

Write-Host "Co $($unpushedCommits.Count) commits chua push:" -ForegroundColor Green
Write-Host ""
$unpushedCommits | ForEach-Object { Write-Host "  $_" -ForegroundColor White }
Write-Host ""

Write-Host "Chon so luong commits muon push (1-$($unpushedCommits.Count)):" -ForegroundColor Cyan
$numToPush = Read-Host "Nhap so (hoac 'all' de push tat ca)"

if ($numToPush -eq "all") {
    Write-Host ""
    Write-Host "Dang push tat ca commits..." -ForegroundColor Yellow
    git push origin main
} else {
    $num = [int]$numToPush
    if ($num -gt 0 -and $num -le $unpushedCommits.Count) {
        Write-Host ""
        Write-Host "Dang push $num commit(s)..." -ForegroundColor Yellow
        
        # Push từng commit
        for ($i = $unpushedCommits.Count - $num; $i -lt $unpushedCommits.Count; $i++) {
            $commitHash = ($unpushedCommits[$i] -split ' ')[0]
            Write-Host "  Pushing: $($unpushedCommits[$i])" -ForegroundColor Green
            git push origin "${commitHash}:refs/heads/main"
        }
    } else {
        Write-Host "So nhap khong hop le!" -ForegroundColor Red
        exit
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host " PUSH THANH CONG!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Xem tai: https://github.com/ToanTranDuc/Bagisto/commits" -ForegroundColor Cyan
Write-Host ""
