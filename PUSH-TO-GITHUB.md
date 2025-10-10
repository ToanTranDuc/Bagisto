## 🚀 HƯỚNG DẪN TẠO REPOSITORY GITHUB

### Bước 1: Tạo Repository mới trên GitHub

1. **Truy cập**: https://github.com/new

2. **Điền thông tin**:
   ```
   Repository name: Bagisto
   Description: Bagisto 2.3 - E-commerce Platform (Customized & Optimized)
   
   Visibility:
   ○ Public  (Công khai - ai cũng thấy)
   ● Private (Riêng tư - chỉ bạn và người được mời)
   
   ⬜ KHÔNG chọn: "Add a README file"
   ⬜ KHÔNG chọn: "Add .gitignore"  
   ⬜ KHÔNG chọn: "Choose a license"
   ```

3. **Click**: `Create repository`

4. **Copy URL repository** (sẽ hiển thị dạng):
   ```
   https://github.com/YOUR_USERNAME/Bagisto.git
   ```

---

### Bước 2: Kết nối Local Repository với GitHub

**Mở PowerShell tại `D:\bagisto\bagisto-2.3` và chạy:**

```powershell
# Thay YOUR_USERNAME bằng username GitHub của bạn
git remote add origin https://github.com/YOUR_USERNAME/Bagisto.git

# Đổi branch thành main
git branch -M main

# Push code lên GitHub (lần đầu sẽ yêu cầu đăng nhập)
git push -u origin main
```

**Ví dụ cụ thể:**
```powershell
# Nếu username GitHub là "johnsmith"
git remote add origin https://github.com/johnsmith/Bagisto.git
git branch -M main
git push -u origin main
```

---

### Bước 3: Xác thực GitHub (khi push lần đầu)

Khi chạy lệnh `git push`, Windows sẽ hiện cửa sổ xác thực:

**Tùy chọn 1: Sign in with Browser** (Dễ nhất)
1. Click "Sign in with your browser"
2. Đăng nhập GitHub trên trình duyệt
3. Cho phép Git Credential Manager truy cập
4. Xong! Lần sau tự động đăng nhập

**Tùy chọn 2: Personal Access Token**
1. Vào: https://github.com/settings/tokens
2. Click "Generate new token (classic)"
3. Chọn quyền: `repo` (full control of private repositories)
4. Generate và copy token
5. Dán token vào ô "Password" khi push

---

### Bước 4: Kiểm tra kết quả

Sau khi push thành công:
1. Truy cập: `https://github.com/YOUR_USERNAME/Bagisto`
2. Bạn sẽ thấy toàn bộ source code đã được upload

---

### Bước 5: Mời bạn bè vào Repository (nếu Private)

**Nếu bạn chọn Private, cần mời bạn bè:**

1. Vào repository: `https://github.com/YOUR_USERNAME/Bagisto`
2. Click tab **Settings**
3. Click **Collaborators** (bên trái)
4. Click **Add people**
5. Nhập username hoặc email GitHub của bạn bè
6. Click **Add [username] to this repository**
7. Bạn bè sẽ nhận email mời

---

### Bước 6: Bạn bè clone repository

**Bạn bè chạy lệnh:**

```bash
# Clone repository
git clone https://github.com/YOUR_USERNAME/Bagisto.git

# Di chuyển vào folder
cd Bagisto

# Cài đặt dependencies
composer install
npm install

# Copy file .env
copy .env.example .env

# Chỉnh sửa .env với thông tin database
# DB_DATABASE=bagisto_db
# DB_USERNAME=root
# DB_PASSWORD=

# Generate application key
php artisan key:generate

# Tạo database và chạy migrations
php artisan migrate --seed

# Cache configuration
php artisan config:cache
php artisan route:cache

# Chạy website
php artisan serve
```

---

## 🔄 CẬP NHẬT CODE SAU NÀY

### Khi bạn thay đổi code:

```powershell
# Xem file đã thay đổi
git status

# Thêm tất cả thay đổi
git add .

# Commit với message mô tả
git commit -m "Thêm tính năng X hoặc sửa lỗi Y"

# Push lên GitHub
git push
```

### Khi bạn bè muốn lấy code mới nhất:

```bash
# Pull code mới từ GitHub
git pull

# Cài dependencies mới (nếu có thay đổi)
composer install
npm install

# Clear cache và cache lại
php artisan optimize:clear
php artisan config:cache
php artisan route:cache
```

---

## ⚠️ LƯU Ý QUAN TRỌNG

### File KHÔNG được push lên GitHub (đã có trong .gitignore):
- ✅ `/vendor/` - Sẽ cài lại bằng `composer install`
- ✅ `/node_modules/` - Sẽ cài lại bằng `npm install`
- ✅ `.env` - File cấu hình cá nhân (mỗi người có database riêng)
- ✅ `/storage/logs/` - File log không cần thiết
- ✅ `/storage/framework/cache/` - Cache tạm thời

### Những gì ĐÃ được push:
- ✅ Source code PHP
- ✅ Config files
- ✅ Database migrations
- ✅ Frontend assets (resources/)
- ✅ Documentation files
- ✅ Package dependencies list (composer.json, package.json)

---

## 📊 THÔNG TIN REPOSITORY

**Số file đã commit**: 7,775 files
**Kích thước ước tính**: ~50-80MB (không bao gồm vendor & node_modules)
**Thời gian push**: ~5-15 phút (tùy tốc độ mạng)

---

## ❓ XỬ LÝ LỖI

### Lỗi: "remote origin already exists"
```powershell
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/Bagisto.git
```

### Lỗi: "failed to push some refs"
```powershell
git pull origin main --allow-unrelated-histories
git push -u origin main
```

### Lỗi: "Authentication failed"
- Dùng Personal Access Token thay vì password
- Hoặc dùng GitHub Desktop: https://desktop.github.com

---

**Sẵn sàng push?** Hãy làm theo Bước 1 trước nhé! 🚀
