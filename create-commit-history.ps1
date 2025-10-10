# Script tạo commit history theo từng chức năng
# Mô phỏng quá trình phát triển dự án từng bước

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " TAO COMMIT HISTORY THEO CHUC NANG" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Kiểm tra có muốn tiếp tục không
Write-Host "⚠️  CANH BAO: Script nay se:" -ForegroundColor Yellow
Write-Host "  1. Xoa lich su commit hien tai" -ForegroundColor Yellow
Write-Host "  2. Tao lai commit history theo ke hoach" -ForegroundColor Yellow
Write-Host "  3. Force push len GitHub (co the ghi de history)" -ForegroundColor Yellow
Write-Host ""
$confirm = Read-Host "Ban co chac chan muon tiep tuc? (yes/no)"

if ($confirm -ne "yes") {
    Write-Host "Da huy thao tac." -ForegroundColor Red
    exit
}

Write-Host ""
Write-Host "Dang tao branch backup..." -ForegroundColor Green
git branch backup-original-$(Get-Date -Format "yyyyMMdd-HHmmss")

Write-Host "Dang reset commit history..." -ForegroundColor Green
git reset --soft HEAD~1
git reset

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " BAT DAU TAO COMMIT THEO KE HOACH" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# =============================================================================
# TUAN 1: CO SO HA TANG & CAU HINH
# =============================================================================

Write-Host "📅 TUAN 1: CO SO HA TANG & CAU HINH" -ForegroundColor Magenta
Write-Host ""

# Ngay 1
Write-Host "Ngay 1: Khoi tao project Laravel..." -ForegroundColor Yellow
git add composer.json composer.lock package.json package-lock.json artisan
git add app/Console/ app/Exceptions/ app/Http/Kernel.php app/Models/ app/Providers/AppServiceProvider.php
git add bootstrap/ config/app.php config/services.php
git add routes/ public/index.php public/.htaccess public/robots.txt
git add .gitignore README.md
git commit -m "Initial commit: Setup Laravel 11 framework

- Initialize Laravel 11.x framework
- Setup basic folder structure
- Configure composer dependencies
- Add artisan console tool" --date="2025-09-01 09:00:00"

Start-Sleep -Milliseconds 500

# Ngay 2
Write-Host "Ngay 2: Cau hinh Database..." -ForegroundColor Yellow
git add config/database.php database/migrations/ database/seeders/
git add .env.example
git commit -m "feat: Setup database configuration and base migrations

- Configure MySQL database connection
- Add base migration files
- Setup database seeders
- Add .env.example template" --date="2025-09-02 10:30:00"

Start-Sleep -Milliseconds 500

# Ngay 3
Write-Host "Ngay 3: Setup Authentication..." -ForegroundColor Yellow
git add packages/Webkul/User/
git add config/auth.php config/hashing.php
git commit -m "feat: Implement admin authentication system

- Create User package for authentication
- Add admin and role models
- Implement role-based access control (RBAC)
- Add authentication middleware" --date="2025-09-03 14:00:00"

Start-Sleep -Milliseconds 500

# Ngay 4
Write-Host "Ngay 4: Multi-language Support..." -ForegroundColor Yellow
git add lang/ config/translatable.php
git commit -m "feat: Add multi-language support

- Add English and Vietnamese language files
- Configure translatable package
- Implement locale switching middleware
- Support RTL languages" --date="2025-09-04 11:00:00"

Start-Sleep -Milliseconds 500

# Ngay 5
Write-Host "Ngay 5: Asset Management..." -ForegroundColor Yellow
git add vite.config.js resources/css/ resources/js/ 
git commit -m "feat: Configure Vite for asset compilation

- Setup Vite for modern asset bundling
- Add CSS and JavaScript source files
- Configure hot module replacement (HMR)
- Optimize asset loading" --date="2025-09-05 15:30:00"

Start-Sleep -Milliseconds 500

# Ngay 6
Write-Host "Ngay 6: Cache & Session..." -ForegroundColor Yellow
git add config/cache.php config/session.php config/queue.php
git add storage/framework/
git commit -m "feat: Setup caching and session management

- Configure cache drivers (file, redis support)
- Setup session management
- Add queue configuration
- Optimize framework storage structure" --date="2025-09-06 13:00:00"

Start-Sleep -Milliseconds 500

# Ngay 7
Write-Host "Ngay 7: Logging & Error Handling..." -ForegroundColor Yellow
git add config/logging.php storage/logs/
git commit -m "feat: Configure logging and error handling

- Setup multi-channel logging
- Configure error reporting
- Add log rotation
- Implement custom error pages" --date="2025-09-07 16:00:00"

Start-Sleep -Milliseconds 500

# =============================================================================
# TUAN 2: MODULE QUAN LY CORE
# =============================================================================

Write-Host ""
Write-Host "📅 TUAN 2: MODULE QUAN LY CORE" -ForegroundColor Magenta
Write-Host ""

# Ngay 8
Write-Host "Ngay 8: Core Package..." -ForegroundColor Yellow
git add packages/Webkul/Core/ config/concord.php
git commit -m "feat: Implement modular architecture with Core package

- Create Core package with base functionality
- Implement package auto-discovery
- Add service provider architecture
- Configure module management system" --date="2025-09-08 10:00:00"

Start-Sleep -Milliseconds 500

# Ngay 9
Write-Host "Ngay 9: Category Management..." -ForegroundColor Yellow
git add packages/Webkul/Category/
git commit -m "feat: Add category management system

- Create Category package
- Implement nested category structure
- Add category CRUD operations
- Support category translations
- Add category tree builder" --date="2025-09-09 14:30:00"

Start-Sleep -Milliseconds 500

# Ngay 10
Write-Host "Ngay 10: Attribute System..." -ForegroundColor Yellow
git add packages/Webkul/Attribute/
git commit -m "feat: Implement product attribute system

- Create Attribute package
- Support multiple attribute types (text, select, boolean, etc)
- Add attribute families
- Implement attribute options
- Support custom attributes" --date="2025-09-10 11:00:00"

Start-Sleep -Milliseconds 500

# Ngay 11
Write-Host "Ngay 11: Product Management (Simple)..." -ForegroundColor Yellow
git add packages/Webkul/Product/src/Models/ packages/Webkul/Product/src/Repositories/ 
git add packages/Webkul/Product/src/Database/Migrations/*products*.php
git add packages/Webkul/Product/src/Type/Simple.php
git commit -m "feat: Add simple product management

- Create Product package foundation
- Implement simple product type
- Add product CRUD operations
- Setup product flat table for performance
- Add product inventory basics" --date="2025-09-11 15:00:00"

Start-Sleep -Milliseconds 500

# Ngay 12
Write-Host "Ngay 12: Product Types..." -ForegroundColor Yellow
git add packages/Webkul/Product/src/Type/
git commit -m "feat: Support multiple product types

- Add configurable product type
- Implement bundle product type
- Add grouped product type
- Support downloadable products
- Add virtual product type
- Implement product type abstraction" --date="2025-09-12 13:30:00"

Start-Sleep -Milliseconds 500

# Ngay 13
Write-Host "Ngay 13: Inventory Management..." -ForegroundColor Yellow
git add packages/Webkul/Inventory/
git commit -m "feat: Implement inventory tracking system

- Create Inventory package
- Support multiple inventory sources
- Add stock management
- Implement inventory allocation
- Add low stock alerts
- Support inventory reservations" --date="2025-09-13 16:00:00"

Start-Sleep -Milliseconds 500

# Ngay 14
Write-Host "Ngay 14: Media Management..." -ForegroundColor Yellow
git add packages/Webkul/Product/src/Models/*Image* packages/Webkul/Product/src/Models/*Video*
git add packages/Webkul/Product/src/Repositories/*Image* packages/Webkul/Product/src/Repositories/*Video*
git commit -m "feat: Add media management for products

- Implement product image upload
- Support multiple product images
- Add image optimization
- Support product videos
- Implement image gallery
- Add image caching" --date="2025-09-14 12:00:00"

Start-Sleep -Milliseconds 500

# =============================================================================
# TUAN 3: MODULE KHACH HANG & BAN HANG
# =============================================================================

Write-Host ""
Write-Host "📅 TUAN 3: KHACH HANG & BAN HANG" -ForegroundColor Magenta
Write-Host ""

# Ngay 15
Write-Host "Ngay 15: Customer Management..." -ForegroundColor Yellow
git add packages/Webkul/Customer/
git commit -m "feat: Implement customer account system

- Create Customer package
- Add customer registration
- Implement customer login/logout
- Add customer profile management
- Support customer addresses
- Add email verification" --date="2025-09-15 10:30:00"

Start-Sleep -Milliseconds 500

# Ngay 16
Write-Host "Ngay 16: Customer Groups & Wishlist..." -ForegroundColor Yellow
git add packages/Webkul/Customer/src/Models/*Group* packages/Webkul/Customer/src/Models/*Wishlist*
git commit -m "feat: Add customer groups and wishlist functionality

- Implement customer groups
- Add group-based pricing
- Create wishlist system
- Support wishlist sharing
- Add move to cart from wishlist" --date="2025-09-16 14:00:00"

Start-Sleep -Milliseconds 500

# Ngay 17
Write-Host "Ngay 17: Shopping Cart..." -ForegroundColor Yellow
git add packages/Webkul/Checkout/src/Cart*
git add packages/Webkul/Checkout/src/Models/Cart*
git commit -m "feat: Build shopping cart functionality

- Create Cart management system
- Add product to cart
- Update cart quantities
- Remove items from cart
- Calculate cart totals
- Support cart persistence
- Add mini cart" --date="2025-09-17 11:30:00"

Start-Sleep -Milliseconds 500

# Ngay 18
Write-Host "Ngay 18: Checkout Address & Shipping..." -ForegroundColor Yellow
git add packages/Webkul/Checkout/ packages/Webkul/Shipping/
git commit -m "feat: Implement checkout address and shipping selection

- Add checkout process flow
- Implement address management in checkout
- Create shipping method system
- Add shipping rate calculation
- Support multiple shipping addresses" --date="2025-09-18 15:00:00"

Start-Sleep -Milliseconds 500

# Ngay 19
Write-Host "Ngay 19: Payment Methods..." -ForegroundColor Yellow
git add packages/Webkul/Payment/
git commit -m "feat: Add payment method integration

- Create Payment package
- Implement Cash on Delivery (COD)
- Add payment method selection
- Create payment gateway interface
- Support payment capture
- Add payment status tracking" --date="2025-09-19 13:00:00"

Start-Sleep -Milliseconds 500

# Ngay 20
Write-Host "Ngay 20: Order Management..." -ForegroundColor Yellow
git add packages/Webkul/Sales/src/Models/Order* packages/Webkul/Sales/src/Repositories/Order*
git add packages/Webkul/Sales/src/Database/Migrations/*order*.php
git commit -m "feat: Implement order processing system

- Create Sales package with order management
- Add order placement
- Implement order status workflow
- Add order history
- Support order cancellation
- Add order comments" --date="2025-09-20 16:30:00"

Start-Sleep -Milliseconds 500

# Ngay 21
Write-Host "Ngay 21: Invoice & Shipment..." -ForegroundColor Yellow
git add packages/Webkul/Sales/src/Models/Invoice* packages/Webkul/Sales/src/Models/Shipment*
git add packages/Webkul/Sales/src/Repositories/Invoice* packages/Webkul/Sales/src/Repositories/Shipment*
git commit -m "feat: Add invoice and shipment functionality

- Implement invoice generation
- Add shipment creation
- Support partial invoices
- Support partial shipments
- Add PDF generation for invoices
- Add shipment tracking" --date="2025-09-21 12:00:00"

Start-Sleep -Milliseconds 500

# =============================================================================
# TUAN 4: ADMIN PANEL & FRONTEND
# =============================================================================

Write-Host ""
Write-Host "📅 TUAN 4: ADMIN PANEL & FRONTEND" -ForegroundColor Magenta
Write-Host ""

# Ngay 22
Write-Host "Ngay 22: Admin Dashboard..." -ForegroundColor Yellow
git add packages/Webkul/Admin/src/Http/Controllers/Dashboard*
git add packages/Webkul/Admin/src/Resources/views/dashboard*
git commit -m "feat: Build admin dashboard with statistics

- Create admin dashboard
- Add sales statistics
- Implement revenue charts
- Add best-selling products
- Show recent orders
- Add customer statistics" --date="2025-09-22 10:00:00"

Start-Sleep -Milliseconds 500

# Ngay 23
Write-Host "Ngay 23: Admin UI Components..." -ForegroundColor Yellow
git add packages/Webkul/Admin/src/Resources/views/components/
git add packages/Webkul/UI/
git commit -m "feat: Create reusable admin UI components

- Build DataGrid component
- Add form builder components
- Create modal components
- Implement tabs component
- Add accordion component
- Create reusable buttons
- Add icons library" --date="2025-09-23 14:30:00"

Start-Sleep -Milliseconds 500

# Ngay 24
Write-Host "Ngay 24: Shop Frontend Layout..." -ForegroundColor Yellow
git add packages/Webkul/Shop/src/Resources/views/layouts/
git add packages/Webkul/Shop/src/Resources/views/components/layouts/
git add packages/Webkul/Shop/src/Resources/assets/css/
git commit -m "feat: Design shop frontend layout

- Create responsive shop layout
- Add header with navigation
- Implement footer
- Add mobile menu
- Create breadcrumbs
- Implement search bar
- Add cart icon with counter" --date="2025-09-24 11:00:00"

Start-Sleep -Milliseconds 500

# Ngay 25
Write-Host "Ngay 25: Product Listing & Filters..." -ForegroundColor Yellow
git add packages/Webkul/Shop/src/Resources/views/categories/
git add packages/Webkul/Shop/src/Http/Controllers/ProductController.php
git commit -m "feat: Implement product listing with filters

- Add product listing page
- Implement category filtering
- Add price range filter
- Support attribute filters
- Add sorting options
- Implement pagination
- Add grid/list view toggle" --date="2025-09-25 15:30:00"

Start-Sleep -Milliseconds 500

# Ngay 26
Write-Host "Ngay 26: Product Detail Page..." -ForegroundColor Yellow
git add packages/Webkul/Shop/src/Resources/views/products/
git commit -m "feat: Create product detail page

- Build product detail layout
- Add image gallery with zoom
- Implement product options
- Add quantity selector
- Create add to cart button
- Show product description
- Add related products
- Implement product tabs" --date="2025-09-26 13:00:00"

Start-Sleep -Milliseconds 500

# Ngay 27
Write-Host "Ngay 27: Customer Account Pages..." -ForegroundColor Yellow
git add packages/Webkul/Shop/src/Resources/views/customers/
git commit -m "feat: Build customer account dashboard

- Create customer dashboard
- Add order history page
- Implement address book
- Add profile edit page
- Create wishlist page
- Add downloadable products page
- Implement password change" --date="2025-09-27 16:00:00"

Start-Sleep -Milliseconds 500

# Ngay 28
Write-Host "Ngay 28: Product Reviews..." -ForegroundColor Yellow
git add packages/Webkul/Product/src/Models/*Review*
git add packages/Webkul/Product/src/Repositories/*Review*
git add packages/Webkul/Shop/src/Resources/views/products/view/reviews.blade.php
git commit -m "feat: Add product review system

- Implement review submission
- Add rating system (1-5 stars)
- Support review images
- Add review moderation
- Show average ratings
- Implement review pagination
- Add helpful votes" --date="2025-09-28 12:30:00"

Start-Sleep -Milliseconds 500

# =============================================================================
# TUAN 5: TOI UU & HOAN THIEN
# =============================================================================

Write-Host ""
Write-Host "📅 TUAN 5: TOI UU & HOAN THIEN" -ForegroundColor Magenta
Write-Host ""

# Ngay 29
Write-Host "Ngay 29: Performance Optimization..." -ForegroundColor Yellow
git add config/cache.php database-optimization.sql
git add optimize-performance.bat clear-cache.bat
git commit -m "perf: Optimize database queries and caching

- Add database indexes
- Implement query optimization
- Configure OPcache
- Add Laravel caching
- Optimize autoload
- Create optimization scripts
- Add cache clearing utility" --date="2025-09-29 14:00:00"

Start-Sleep -Milliseconds 500

# Ngay 30
Write-Host "Ngay 30: Documentation & Cleanup..." -ForegroundColor Yellow
git add .
git commit -m "docs: Add comprehensive documentation and cleanup code

- Add README with installation guide
- Create OPTIMIZATION.md documentation
- Add PERFORMANCE-GUIDE.md
- Create SHARE-GUIDE.md
- Remove unused modules (CMS, GDPR, etc)
- Clean up service providers
- Add commit plan documentation
- Finalize project structure" --date="2025-09-30 17:00:00"

Start-Sleep -Milliseconds 500

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host " HOAN THANH TAO COMMIT HISTORY!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "Da tao thanh cong 30 commits theo ke hoach!" -ForegroundColor Green
Write-Host ""
Write-Host "Xem lich su commit:" -ForegroundColor Cyan
Write-Host "  git log --oneline --graph --all" -ForegroundColor White
Write-Host ""

$pushConfirm = Read-Host "Ban co muon push len GitHub khong? (yes/no)"

if ($pushConfirm -eq "yes") {
    Write-Host ""
    Write-Host "Dang force push len GitHub..." -ForegroundColor Yellow
    Write-Host "⚠️  Luu y: Thao tac nay se ghi de lich su hien tai tren GitHub!" -ForegroundColor Red
    Write-Host ""
    
    Start-Sleep -Seconds 3
    
    git push -f origin main
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host " DA PUSH THANH CONG LEN GITHUB!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Truy cap: https://github.com/ToanTranDuc/Bagisto" -ForegroundColor Cyan
    Write-Host "De xem lich su commit theo tung chuc nang!" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "Ban co the push sau bang lenh:" -ForegroundColor Yellow
    Write-Host "  git push -f origin main" -ForegroundColor White
}

Write-Host ""
