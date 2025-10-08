# 🚀 HƯỚNG DẪN PUSH BAGISTO LÊN GITHUB

## 📋 Các Bước Thực Hiện

### ✅ Bước 1: Tạo Repository trên GitHub

1. Truy cập: https://github.com/new
2. Điền thông tin:
   - **Repository name**: `Bagisto`
   - **Description**: "Bagisto 2.3 - E-commerce Platform (Customized)"
   - **Visibility**: 
     - ✅ **Private** (nếu muốn riêng tư, chỉ bạn và người được mời mới thấy)
     - ⬜ **Public** (nếu muốn công khai)
   - ⬜ KHÔNG chọn: "Add a README file"
   - ⬜ KHÔNG chọn: "Add .gitignore"
   - ⬜ KHÔNG chọn: "Choose a license"
3. Click **"Create repository"**
4. **LƯU LẠI URL** repository hiển thị (dạng: `https://github.com/USERNAME/Bagisto.git`)

---

### ✅ Bước 2: Khởi tạo Git trong project (ĐÃ THỰC HIỆN)

```bash
# Khởi tạo Git repository
git init

# Cấu hình thông tin cá nhân (nếu chưa có)
git config user.name "Tên của bạn"
git config user.email "email@example.com"

# Thêm tất cả file vào Git
git add .

# Commit lần đầu
git commit -m "Initial commit: Bagisto 2.3 customized version"
```

---

### ✅ Bước 3: Kết nối với GitHub và Push code

**Thay thế `USERNAME` bằng tên GitHub của bạn trong lệnh dưới đây:**

```bash
# Kết nối với repository GitHub
git remote add origin https://github.com/USERNAME/Bagisto.git

# Đổi tên branch thành main
git branch -M main

# Push code lên GitHub
git push -u origin main
```

**Lưu ý:** Khi push lần đầu, GitHub sẽ yêu cầu đăng nhập:
- Windows sẽ hiện cửa sổ xác thực
- Chọn "Sign in with your browser" hoặc dùng Personal Access Token

---

### ✅ Bước 4: Chia sẻ với bạn bè

**Gửi link repository cho bạn bè:**
```
https://github.com/USERNAME/Bagisto
```

**Nếu repository là Private, cần mời bạn bè:**
1. Vào repository trên GitHub
2. Click tab **"Settings"**
3. Click **"Collaborators"** (bên trái)
4. Click **"Add people"**
5. Nhập username/email của bạn bè
6. Gửi lời mời

---

### ✅ Bước 5: Bạn bè clone về máy

**Bạn bè chạy lệnh:**
```bash
# Clone repository
git clone https://github.com/USERNAME/Bagisto.git

# Di chuyển vào thư mục
cd Bagisto

# Cài đặt dependencies
composer install
npm install

# Copy file .env
copy .env.example .env

# Sửa cấu hình database trong .env
# DB_DATABASE=bagisto_db
# DB_USERNAME=root
# DB_PASSWORD=

# Generate key
php artisan key:generate

# Tạo database và migrate
php artisan migrate --seed

# Cache configuration
php artisan config:cache
php artisan route:cache

# Chạy website
php artisan serve
```

---

## 🔄 CẬP NHẬT CODE SAU NÀY

### Khi bạn thay đổi code và muốn cập nhật lên GitHub:

```bash
# Kiểm tra file đã thay đổi
git status

# Thêm tất cả thay đổi
git add .

# Commit với message mô tả
git commit -m "Mô tả những gì đã thay đổi"

# Push lên GitHub
git push
```

### Khi bạn bè muốn cập nhật code mới nhất:

```bash
# Pull code mới từ GitHub
git pull

# Cài đặt dependencies mới (nếu có)
composer install
npm install

# Clear và cache lại
php artisan optimize:clear
php artisan config:cache
php artisan route:cache
```

---

## 🔐 XÁC THỰC GITHUB

### Cách 1: GitHub Desktop (Dễ nhất)
1. Tải GitHub Desktop: https://desktop.github.com
2. Đăng nhập GitHub
3. Mọi thao tác push/pull sẽ tự động xác thực

### Cách 2: Personal Access Token (Khuyên dùng)
1. Vào: https://github.com/settings/tokens
2. Click **"Generate new token (classic)"**
3. Chọn quyền: `repo` (full control)
4. Generate và copy token
5. Khi push, dùng token làm password

### Cách 3: SSH Key
```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your_email@example.com"

# Copy public key
cat ~/.ssh/id_ed25519.pub

# Thêm vào GitHub: Settings → SSH and GPG keys → New SSH key
```

Sau đó đổi remote URL:
```bash
git remote set-url origin git@github.com:USERNAME/Bagisto.git
```

---

## 📊 FILE ĐÃ ĐƯỢC LOẠI TRỪ (.gitignore)

Các file/folder sau KHÔNG được push lên GitHub:
- ✅ `/vendor/` - Cài lại bằng `composer install`
- ✅ `/node_modules/` - Cài lại bằng `npm install`
- ✅ `.env` - File cấu hình cá nhân
- ✅ `/storage/logs/` - File log
- ✅ `/storage/framework/cache/` - Cache tạm
- ✅ `/storage/framework/sessions/` - Session
- ✅ `/storage/debugbar/` - Debug info

---

## ❓ TROUBLESHOOTING

### Lỗi: "fatal: not a git repository"
```bash
# Chạy lại lệnh init
git init
```

### Lỗi: "remote origin already exists"
```bash
# Xóa remote cũ và thêm lại
git remote remove origin
git remote add origin https://github.com/USERNAME/Bagisto.git
```

### Lỗi: "failed to push some refs"
```bash
# Pull trước rồi push lại
git pull origin main --allow-unrelated-histories
git push -u origin main
```

### Lỗi: "Authentication failed"
- Dùng GitHub Desktop hoặc Personal Access Token
- Hoặc cài đặt Git Credential Manager

---

## 💡 MẸO HAY

1. **Commit thường xuyên** với message rõ ràng
2. **Tạo branch** cho feature mới: `git checkout -b feature-name`
3. **Pull trước khi push** để tránh conflict
4. **Viết README.md** với hướng dẫn cài đặt
5. **Sử dụng .gitignore** để không push file thừa

---

## 📝 CẤU TRÚC PROJECT TRÊN GITHUB

```
Bagisto/
├── .gitignore          ✅ Đã có
├── README.md           📝 Nên tạo
├── SHARE-GUIDE.md      ✅ Đã có
├── PERFORMANCE-*.md    ✅ Đã có
├── composer.json       ✅ Có
├── package.json        ✅ Có
├── artisan             ✅ Có
├── app/                ✅ Có
├── config/             ✅ Có
├── database/           ✅ Có
├── packages/           ✅ Có
├── public/             ✅ Có
├── resources/          ✅ Có
├── routes/             ✅ Có
└── ...

KHÔNG CÓ:
├── vendor/             ❌ Cài bằng composer
├── node_modules/       ❌ Cài bằng npm
├── .env                ❌ Config cá nhân
└── storage/logs/       ❌ Log files
```

---

**Tạo bởi**: GitHub Copilot  
**Ngày**: 2025-10-08  
**Mục đích**: Hướng dẫn push Bagisto lên GitHub và chia sẻ với team
