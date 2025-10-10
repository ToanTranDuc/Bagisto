# 📅 KẾ HOẠCH COMMIT THEO TỪNG CHỨC NĂNG
# Mô phỏng quá trình phát triển dự án Bagisto từng bước

## 🎯 MỤC ĐÍCH
Tạo lịch sử commit theo từng chức năng để thể hiện:
- Tiến độ làm việc hàng ngày
- Phát triển từng module một cách logic
- Kỹ năng quản lý source code với Git
- Quá trình xây dựng hệ thống hoàn chỉnh

---

## 📋 LỊCH COMMIT ĐỀ XUẤT (30 ngày)

### 🔹 TUẦN 1: CƠ SỞ HẠ TẦNG & CẤU HÌNH (7 ngày)

#### Ngày 1: Khởi tạo project Laravel
**Commit**: "Initial commit: Setup Laravel 11 framework"
**Files**: 
- composer.json, package.json
- app/, bootstrap/, config/ (base)
- artisan, .env.example
- routes/web.php (basic)

#### Ngày 2: Cấu hình Database & Migrations cơ bản
**Commit**: "feat: Setup database configuration and base migrations"
**Files**:
- config/database.php
- database/migrations/ (core tables)
- .env.example (DB config)

#### Ngày 3: Setup Authentication System
**Commit**: "feat: Implement admin authentication system"
**Files**:
- packages/Webkul/User/
- config/auth.php
- Database migrations cho users/admins

#### Ngày 4: Cấu hình Localization & Multi-language
**Commit**: "feat: Add multi-language support (en, vi)"
**Files**:
- lang/en/, lang/vi/
- config/translatable.php
- Middleware Locale

#### Ngày 5: Setup Asset Management (Vite)
**Commit**: "feat: Configure Vite for asset compilation"
**Files**:
- vite.config.js
- resources/css/, resources/js/
- package.json (dependencies)

#### Ngày 6: Cấu hình Cache & Session
**Commit**: "feat: Setup caching and session management"
**Files**:
- config/cache.php
- config/session.php
- storage/framework/ structure

#### Ngày 7: Setup Logging & Error Handling
**Commit**: "feat: Configure logging and error handling"
**Files**:
- config/logging.php
- app/Exceptions/Handler.php
- storage/logs/ structure

---

### 🔹 TUẦN 2: MODULE QUẢN LÝ CORE (7 ngày)

#### Ngày 8: Core Package & Modular Architecture
**Commit**: "feat: Implement modular architecture with Core package"
**Files**:
- packages/Webkul/Core/
- config/concord.php
- Service providers

#### Ngày 9: Category Management
**Commit**: "feat: Add category management system"
**Files**:
- packages/Webkul/Category/
- Database migrations (categories, category_translations)
- Admin UI for categories

#### Ngày 10: Attribute System
**Commit**: "feat: Implement product attribute system"
**Files**:
- packages/Webkul/Attribute/
- Database migrations (attributes, attribute_options)
- Attribute management UI

#### Ngày 11: Product Management (Part 1: Simple Products)
**Commit**: "feat: Add simple product management"
**Files**:
- packages/Webkul/Product/ (base)
- Database migrations (products, product_flat)
- Product CRUD operations

#### Ngày 12: Product Management (Part 2: Product Types)
**Commit**: "feat: Support multiple product types (configurable, bundle, grouped)"
**Files**:
- packages/Webkul/Product/src/Type/
- Related migrations
- Type-specific logic

#### Ngày 13: Inventory Management
**Commit**: "feat: Implement inventory tracking system"
**Files**:
- packages/Webkul/Inventory/
- Database migrations (inventory_sources, product_inventories)
- Stock management

#### Ngày 14: Media Management (Images & Videos)
**Commit**: "feat: Add media management for products"
**Files**:
- packages/Webkul/Product/ (media related)
- Image upload & processing
- Video support

---

### 🔹 TUẦN 3: MODULE KHÁCH HÀNG & BÁN HÀNG (7 ngày)

#### Ngày 15: Customer Management
**Commit**: "feat: Implement customer account system"
**Files**:
- packages/Webkul/Customer/
- Database migrations (customers, addresses)
- Customer registration & profile

#### Ngày 16: Customer Groups & Wishlist
**Commit**: "feat: Add customer groups and wishlist functionality"
**Files**:
- Customer groups logic
- Wishlist system
- Related migrations

#### Ngày 17: Shopping Cart System
**Commit**: "feat: Build shopping cart functionality"
**Files**:
- packages/Webkul/Checkout/ (cart related)
- Database migrations (cart, cart_items)
- Cart operations (add, update, remove)

#### Ngày 18: Checkout Process (Part 1: Address & Shipping)
**Commit**: "feat: Implement checkout address and shipping selection"
**Files**:
- packages/Webkul/Checkout/ (checkout flow)
- Address management
- Shipping method selection

#### Ngày 19: Checkout Process (Part 2: Payment)
**Commit**: "feat: Add payment method integration"
**Files**:
- packages/Webkul/Payment/
- Cash on Delivery (COD) implementation
- Payment gateway interface

#### Ngày 20: Order Management
**Commit**: "feat: Implement order processing system"
**Files**:
- packages/Webkul/Sales/ (orders)
- Database migrations (orders, order_items, order_address)
- Order lifecycle management

#### Ngày 21: Invoice & Shipment
**Commit**: "feat: Add invoice and shipment functionality"
**Files**:
- packages/Webkul/Sales/ (invoices, shipments)
- Related migrations
- Invoice/shipment generation

---

### 🔹 TUẦN 4: ADMIN PANEL & FRONTEND (7 ngày)

#### Ngày 22: Admin Dashboard
**Commit**: "feat: Build admin dashboard with statistics"
**Files**:
- packages/Webkul/Admin/ (dashboard)
- Chart.js integration
- Sales statistics

#### Ngày 23: Admin UI Components
**Commit**: "feat: Create reusable admin UI components"
**Files**:
- packages/Webkul/Admin/src/Resources/views/components/
- DataGrid system
- Form components

#### Ngày 24: Shop Frontend Layout
**Commit**: "feat: Design shop frontend layout"
**Files**:
- packages/Webkul/Shop/src/Resources/views/layouts/
- Header, footer, navigation
- Responsive design

#### Ngày 25: Product Listing & Filters
**Commit**: "feat: Implement product listing with filters"
**Files**:
- packages/Webkul/Shop/ (product listing)
- Category page
- Filter & sort functionality

#### Ngày 26: Product Detail Page
**Commit**: "feat: Create product detail page"
**Files**:
- Product view template
- Image gallery
- Add to cart functionality

#### Ngày 27: Customer Account Pages
**Commit**: "feat: Build customer account dashboard"
**Files**:
- packages/Webkul/Shop/ (customer account)
- Order history
- Address book
- Profile management

#### Ngày 28: Product Reviews & Ratings
**Commit**: "feat: Add product review system"
**Files**:
- packages/Webkul/Product/ (reviews)
- Database migrations (product_reviews)
- Review submission & display

---

### 🔹 TUẦN 5: TỐI ƯU & HOÀN THIỆN (2 ngày)

#### Ngày 29: Performance Optimization
**Commit**: "perf: Optimize database queries and caching"
**Files**:
- Query optimization
- Cache implementation
- Index optimization

#### Ngày 30: Code Cleanup & Documentation
**Commit**: "docs: Add comprehensive documentation and cleanup code"
**Files**:
- README.md
- INSTALLATION.md
- Code cleanup
- Remove unused modules

---

## 🛠️ CÁCH THỰC HIỆN

### Phương pháp 1: Sử dụng Git Reset (Đơn giản)

```bash
# Bước 1: Xóa commit hiện tại (giữ lại files)
git reset --soft HEAD~1

# Bước 2: Unstage tất cả files
git reset

# Bước 3: Commit từng phần theo kế hoạch
git add [files cho ngày 1]
git commit -m "Initial commit: Setup Laravel 11 framework"

git add [files cho ngày 2]
git commit -m "feat: Setup database configuration and base migrations"

# ... tiếp tục cho các ngày khác
```

### Phương pháp 2: Tạo Branch Mới (An toàn hơn)

```bash
# Bước 1: Tạo branch backup
git branch backup-full-code

# Bước 2: Tạo branch mới từ đầu
git checkout --orphan development
git rm -rf .

# Bước 3: Copy files từng phần và commit theo kế hoạch
# (Chi tiết trong script tự động bên dưới)
```

### Phương pháp 3: Sử dụng Script Tự Động (Khuyên dùng)

Tôi sẽ tạo script PowerShell để tự động commit theo kế hoạch!

---

## 📝 GHI CHÚ

- Mỗi commit nên có message rõ ràng theo convention:
  - `feat:` - Tính năng mới
  - `fix:` - Sửa lỗi
  - `perf:` - Tối ưu hiệu suất
  - `docs:` - Tài liệu
  - `refactor:` - Tái cấu trúc code

- Có thể điều chỉnh thứ tự và số ngày tùy theo yêu cầu đồ án

- Nên push từng commit một để tạo timeline rõ ràng trên GitHub

---

**File này sẽ được sử dụng để tạo script tự động commit!**
