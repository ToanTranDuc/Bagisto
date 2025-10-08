# HƯỚNG DẪN CHIA SẺ SOURCE CODE BAGISTO

## 🎯 Các Cách Chia Sẻ Source Code

### 1️⃣ NÉN VÀ GỬI TRỰC TIẾP

**Bước 1: Chạy file đóng gói**
```bash
# Chạy file package-project.bat (đã tạo sẵn)
.\package-project.bat
```

**Bước 2: Lấy file đã nén**
- File sẽ được lưu tại: `D:\bagisto\backups\bagisto-2.3-YYYYMMDD-HHMMSS.zip`
- Kích thước: Khoảng 50-100MB (không bao gồm vendor, node_modules)

**Bước 3: Gửi qua**
- **Email**: Nếu file < 25MB
- **Google Drive**: https://drive.google.com
- **Dropbox**: https://dropbox.com
- **WeTransfer**: https://wetransfer.com (miễn phí đến 2GB)
- **USB/External Drive**: Copy trực tiếp

---

### 2️⃣ SỬ DỤNG GIT/GITHUB (Khuyên dùng)

**Ưu điểm:**
- Quản lý phiên bản tốt
- Dễ cập nhật và đồng bộ
- Bạn bè có thể clone về dễ dàng
- Có thể làm việc nhóm

**Bước 1: Tạo file .gitignore**
```bash
# File .gitignore đã được tạo sẵn trong project
```

**Bước 2: Khởi tạo Git repository**
```bash
cd D:\bagisto\bagisto-2.3
git init
git add .
git commit -m "Initial commit: Bagisto 2.3 customized"
```

**Bước 3: Tạo repository trên GitHub**
1. Vào https://github.com/new
2. Tạo repository mới (có thể chọn Private nếu không muốn public)
3. Copy URL repository

**Bước 4: Push code lên GitHub**
```bash
git remote add origin https://github.com/YOUR_USERNAME/bagisto-project.git
git branch -M main
git push -u origin main
```

**Bước 5: Chia sẻ với bạn bè**
- Gửi link repository: `https://github.com/YOUR_USERNAME/bagisto-project`
- Bạn bè chạy lệnh: `git clone https://github.com/YOUR_USERNAME/bagisto-project.git`

---

### 3️⃣ SỬ DỤNG GITLAB/BITBUCKET (Tương tự GitHub)

**GitLab**: https://gitlab.com (Free private repositories)
**Bitbucket**: https://bitbucket.org (Free private repositories)

---

## 📋 HƯỚNG DẪN CHO BẠN BÈ CÀI ĐẶT

### Sau khi nhận được source code, bạn bè cần:

**Bước 1: Giải nén/Clone project**
```bash
# Nếu nhận file .zip
unzip bagisto-2.3-YYYYMMDD-HHMMSS.zip
cd bagisto-2.3

# Hoặc nếu dùng Git
git clone https://github.com/YOUR_USERNAME/bagisto-project.git
cd bagisto-project
```

**Bước 2: Cài đặt dependencies**
```bash
# Cài đặt PHP dependencies
composer install

# Cài đặt JavaScript dependencies (nếu cần build frontend)
npm install
```

**Bước 3: Cấu hình môi trường**
```bash
# Copy file .env.example
copy .env.example .env

# Sửa cấu hình database trong .env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=bagisto_db
DB_USERNAME=root
DB_PASSWORD=

# Generate application key
php artisan key:generate
```

**Bước 4: Tạo database và migrate**
```bash
# Tạo database trong phpMyAdmin hoặc MySQL CLI
CREATE DATABASE bagisto_db;

# Chạy migrations và seeding
php artisan migrate --seed

# Tạo storage link
php artisan storage:link
```

**Bước 5: Cache và optimize**
```bash
php artisan config:cache
php artisan route:cache
composer dump-autoload --optimize
```

**Bước 6: Chạy website**
```bash
# Sử dụng XAMPP: Start Apache & MySQL
# Truy cập: http://localhost/bagisto-2.3/public

# Hoặc dùng Laravel development server
php artisan serve
# Truy cập: http://127.0.0.1:8000
```

---

## 🔐 BẢO MẬT

### Những file KHÔNG nên chia sẻ:
- ❌ `.env` - Chứa thông tin nhạy cảm (database password, API keys)
- ❌ `storage/logs/*` - Chứa logs có thể có thông tin nhạy cảm
- ❌ `vendor/` - Cài lại bằng composer install
- ❌ `node_modules/` - Cài lại bằng npm install

### File .gitignore đã được cấu hình để loại trừ:
- vendor/
- node_modules/
- .env
- storage/logs/
- storage/framework/cache/
- storage/framework/sessions/
- storage/framework/views/
- storage/debugbar/

---

## 📊 SO SÁNH CÁC PHƯƠNG PHÁP

| Phương pháp | Ưu điểm | Nhược điểm | Phù hợp cho |
|-------------|---------|------------|-------------|
| **Nén file .zip** | Đơn giản, nhanh | File lớn, khó cập nhật | Chia sẻ 1 lần |
| **GitHub/GitLab** | Quản lý phiên bản, dễ cập nhật | Cần học Git | Làm việc nhóm |
| **Google Drive** | Dễ dùng, dung lượng lớn | Không có version control | Chia sẻ file lớn |
| **WeTransfer** | Nhanh, không cần tài khoản | Link hết hạn sau 7 ngày | Gửi nhanh |

---

## 🚀 KHUYẾN NGHỊ

**Cho bạn bè trong team lập trình:**
→ Dùng **GitHub/GitLab** để có thể cập nhật và làm việc nhóm

**Cho người chỉ cần demo/test:**
→ Dùng **file .zip** gửi qua Google Drive/WeTransfer

**Cho dự án lớn, lâu dài:**
→ Kết hợp **Git** + **Documentation** + **CI/CD**

---

## 💡 MẸO

1. **Tạo file README.md** với hướng dẫn cài đặt chi tiết
2. **Export database** nếu muốn chia sẻ cả data: `mysqldump -u root bagisto_db > bagisto_db.sql`
3. **Tạo video hướng dẫn** nếu bạn bè chưa quen với Laravel
4. **Chia sẻ file .env.example** với cấu hình mẫu (không có thông tin nhạy cảm)

---

## ❓ CÂU HỎI THƯỜNG GẶP

**Q: File .zip quá lớn không gửi được qua email?**
A: Dùng Google Drive, Dropbox, hoặc WeTransfer (free đến 2GB)

**Q: Bạn bè không biết dùng Git?**
A: Gửi file .zip kèm file SETUP-GUIDE.md này

**Q: Muốn cập nhật code cho bạn bè thường xuyên?**
A: Nên dùng GitHub, bạn bè chỉ cần chạy `git pull` để cập nhật

**Q: Có cần gửi thư mục vendor/ không?**
A: KHÔNG, thư mục này rất lớn (100-200MB) và có thể cài lại bằng `composer install`

**Q: Làm sao backup database để gửi kèm?**
A: Chạy lệnh: `mysqldump -u root bagisto_db > bagisto_db.sql`

---

**Tạo bởi**: GitHub Copilot
**Ngày tạo**: 2025-10-08
