# 🚀 Hướng dẫn chạy Bagisto

## Bước 1: Khởi động XAMPP Services

### ✅ Khởi động MySQL
1. Mở **XAMPP Control Panel**
2. Nhấn nút **Start** bên cạnh **MySQL**
3. Đợi đến khi hiển thị màu xanh
4. Apache đã chạy rồi (httpd process đang hoạt động)

## Bước 2: Kiểm tra kết nối Database

```powershell
# Kiểm tra MySQL đã chạy chưa
Get-Process | Where-Object { $_.ProcessName -like "*mysql*" }

# Test kết nối database
php artisan migrate:status
```

## Bước 3: Chạy Development Server

### Phương án 1: Sử dụng Laravel Artisan (Khuyến nghị)
```powershell
php artisan serve
```
- Website sẽ chạy tại: http://localhost:8000
- Admin Panel: http://localhost:8000/admin

### Phương án 2: Sử dụng XAMPP Apache
```powershell
# Tạo symbolic link trong htdocs
New-Item -ItemType SymbolicLink -Path "C:\xampp\htdocs\bagisto" -Target "D:\bagisto\bagisto-2.3\public"
```
- Website sẽ chạy tại: http://localhost/bagisto
- Admin Panel: http://localhost/bagisto/admin

## Bước 4: Truy cập Website

### 🛍️ Shop Frontend
- URL: http://localhost:8000 (hoặc http://localhost/bagisto)

### 👨‍💼 Admin Panel
- URL: http://localhost:8000/admin (hoặc http://localhost/bagisto/admin)
- Username: kiểm tra trong database hoặc tạo mới bằng seeder

## 🔧 Commands hữu ích

```powershell
# Clear cache
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear

# Tạo storage link (nếu chưa có)
php artisan storage:link

# Chạy queue workers (nếu cần)
php artisan queue:work

# Kiểm tra routes
php artisan route:list

# Kiểm tra config
php artisan config:show database
```

## ⚠️ Troubleshooting

### Lỗi: "No connection could be made"
- ✅ Khởi động MySQL trong XAMPP Control Panel
- ✅ Kiểm tra `.env`: DB_HOST=127.0.0.1, DB_PORT=3306
- ✅ Kiểm tra database `bagisto_db` đã tồn tại chưa

### Lỗi: "Storage not linked"
```powershell
php artisan storage:link
```

### Lỗi: Permission denied (Linux/Mac)
```bash
chmod -R 775 storage bootstrap/cache
```

### Lỗi: Class not found
```powershell
composer dump-autoload
php artisan optimize:clear
```

## 📊 Thông tin cấu hình

- **PHP Version**: 8.2.12 (XAMPP)
- **Laravel Version**: 11.44.2
- **Database**: MySQL (bagisto_db)
- **DB Username**: root
- **DB Password**: (empty)
- **App URL**: http://localhost
- **Timezone**: Asia/Kolkata

## 📦 Modules đã tối ưu (24 modules)

Core & Admin, Product Catalog, Customers & Access Control, Cart/Checkout/Orders, 
Inventory, Promotions & Rules, UI & Tax

**Đã xóa**: CMS, GDPR, Sitemap, DataTransfer, Notification, SocialLogin (4 modules)

---

**Ghi chú**: Đảm bảo MySQL đã chạy trước khi thực hiện bất kỳ lệnh Artisan nào!
