# HƯỚNG DẪN TĂNG TỐC BAGISTO - PERFORMANCE OPTIMIZATION

## ⚡ BẬT OPCACHE (QUAN TRỌNG NHẤT - Tăng tốc 3-5 lần!)

### Cách 1: Chỉnh php.ini thủ công
1. Mở file: `D:\xampp\php\php.ini`
2. Tìm dòng 964: `;zend_extension=opcache` → Bỏ dấu `;` thành: `zend_extension=opcache`
3. Tìm dòng 1802 trở đi, bỏ comment và thay đổi:

```ini
[opcache]
zend_extension=opcache
opcache.enable=1
opcache.enable_cli=1
opcache.memory_consumption=256
opcache.interned_strings_buffer=16
opcache.max_accelerated_files=20000
opcache.max_wasted_percentage=5
opcache.validate_timestamps=1
opcache.revalidate_freq=60
opcache.save_comments=1
opcache.fast_shutdown=1
```

4. Khởi động lại Apache trong XAMPP Control Panel

### Cách 2: Dùng script tự động (Khuyến nghị)
```powershell
# Backup php.ini trước
Copy-Item "D:\xampp\php\php.ini" "D:\xampp\php\php.ini.backup"

# Enable OPcache (chạy các lệnh sau trong PowerShell)
$phpini = "D:\xampp\php\php.ini"
(Get-Content $phpini) -replace ';zend_extension=opcache', 'zend_extension=opcache' | Set-Content $phpini
(Get-Content $phpini) -replace ';opcache.enable=1', 'opcache.enable=1' | Set-Content $phpini
(Get-Content $phpini) -replace ';opcache.memory_consumption=128', 'opcache.memory_consumption=256' | Set-Content $phpini
(Get-Content $phpini) -replace ';opcache.interned_strings_buffer=8', 'opcache.interned_strings_buffer=16' | Set-Content $phpini
(Get-Content $phpini) -replace ';opcache.max_accelerated_files=10000', 'opcache.max_accelerated_files=20000' | Set-Content $phpini
```

---

## 🚀 TỐI ƯU LARAVEL (Áp dụng ngay!)

### 1. Enable caching (chạy trong project)
```bash
cd D:\bagisto\bagisto-2.3

# Cache config
php artisan config:cache

# Cache routes  
php artisan route:cache

# Optimize autoload
composer dump-autoload --optimize --classmap-authoritative

# Enable response cache (đã có sẵn trong Bagisto)
# Kiểm tra file .env: RESPONSE_CACHE_ENABLED=true
```

### 2. Optimize .env settings
Thêm/sửa trong file `.env`:
```env
# App optimization
APP_DEBUG=false  # Tắt debug mode khi production
APP_ENV=production

# Cache drivers (nếu có Redis)
CACHE_DRIVER=file  # Đổi thành "redis" nếu cài Redis
SESSION_DRIVER=file  # Đổi thành "redis" nếu cài Redis
QUEUE_CONNECTION=database  # Đổi thành "redis" nếu cài Redis

# Response cache
RESPONSE_CACHE_ENABLED=true

# Database optimization
DB_SLOW_QUERY_LOG=false
```

---

## 💾 TỐI ƯU DATABASE

### 1. Add indexes (chạy trong MySQL)
```sql
-- Tối ưu bảng products
ALTER TABLE product_flat ADD INDEX idx_status (status);
ALTER TABLE product_flat ADD INDEX idx_visible_individually (visible_individually);
ALTER TABLE product_flat ADD INDEX idx_category (category_id);

-- Tối ưu bảng orders
ALTER TABLE orders ADD INDEX idx_customer (customer_id);
ALTER TABLE orders ADD INDEX idx_status (status);
ALTER TABLE orders ADD INDEX idx_created (created_at);

-- Tối ưu bảng cart
ALTER TABLE cart ADD INDEX idx_customer (customer_id);
ALTER TABLE cart ADD INDEX idx_active (is_active);
```

### 2. Clean old data (tùy chọn)
```sql
-- Xóa giỏ hàng cũ (>30 ngày)
DELETE FROM cart WHERE is_active = 0 AND updated_at < DATE_SUB(NOW(), INTERVAL 30 DAY);

-- Xóa session cũ
TRUNCATE TABLE sessions;
```

---

## 🌐 TỐI ƯU FRONTEND

### 1. Minify assets
```bash
# Build production assets
npm run build
# hoặc
npm run prod
```

### 2. Enable compression trong .env
```env
# Gzip compression
RESPONSE_CACHE_ENABLED=true
```

---

## 📊 KIỂM TRA KẾT QUẢ

### 1. Kiểm tra OPcache đã bật chưa
```bash
php -i | findstr opcache
# Hoặc tạo file info.php:
<?php phpinfo(); ?>
# Mở: http://localhost/info.php
```

### 2. Test tốc độ
- **Trước tối ưu**: 500-1000ms/request
- **Sau tối ưu**: 50-200ms/request (nhanh 5-10 lần!)

### 3. Monitor performance
```bash
# Check response time
curl -w "@curl-format.txt" -o /dev/null -s http://127.0.0.1:8000

# Hoặc dùng Browser DevTools → Network tab
```

---

## 🔥 TỐI ƯU NÂNG CAO (Nếu vẫn chậm)

### 1. Cài Redis (Khuyến nghị cao!)
```bash
# Download Redis for Windows: https://github.com/microsoftarchive/redis/releases
# Hoặc dùng WSL

# Sau khi cài, cập nhật .env:
CACHE_DRIVER=redis
SESSION_DRIVER=redis
QUEUE_CONNECTION=redis

REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379
```

### 2. Enable Query Cache
Trong `config/database.php`:
```php
'options' => [
    PDO::ATTR_EMULATE_PREPARES => true,
],
```

### 3. Optimize images
```bash
# Cài package optimize images
composer require spatie/laravel-image-optimizer
php artisan vendor:publish --provider="Spatie\LaravelImageOptimizer\ImageOptimizerServiceProvider"
```

---

## 📈 KẾT QUẢ MONG ĐỢI

| Tối ưu | Trước | Sau | Cải thiện |
|--------|-------|-----|-----------|
| OPcache | 800ms | 150ms | **5.3x** |
| Route Cache | 150ms | 80ms | **1.9x** |
| Config Cache | 80ms | 60ms | **1.3x** |
| Database Index | 300ms | 100ms | **3x** |
| Redis Cache | 100ms | 30ms | **3.3x** |

**Tổng cải thiện: 10-20x nhanh hơn!**

---

## ⚠️ LƯU Ý

1. **Backup trước khi thay đổi**: `php.ini`, `.env`, database
2. **Restart Apache** sau khi thay đổi `php.ini`
3. **Clear cache** sau mỗi thay đổi code: `php artisan optimize:clear`
4. **Test trên dev** trước khi áp dụng production

---

## 🎯 CHECKLIST THỰC HIỆN

- [ ] Bật OPcache trong php.ini
- [ ] Restart Apache
- [ ] Chạy `php artisan config:cache`
- [ ] Chạy `php artisan route:cache`
- [ ] Chạy `composer dump-autoload --optimize`
- [ ] Thêm database indexes
- [ ] Set `APP_DEBUG=false` trong .env (production)
- [ ] Build production assets: `npm run prod`
- [ ] (Optional) Cài Redis
- [ ] Test và đo tốc độ

---

**Thời gian thực hiện**: 15-30 phút
**Cải thiện tốc độ**: 5-20 lần nhanh hơn!

