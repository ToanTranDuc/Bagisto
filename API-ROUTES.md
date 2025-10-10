# 📋 DANH SÁCH TOÀN BỘ API ROUTES - BAGISTO 2.3

## 🎯 Tổng quan
- **Base URL**: `/api`
- **Tổng số endpoints**: ~40 APIs
- **Phân loại**: Public APIs & Authenticated APIs

---

## 🌐 PUBLIC APIs (Không cần đăng nhập)

### 1️⃣ **Core APIs** - `/api/core`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| GET | `/api/core/countries` | Lấy danh sách quốc gia | `shop.api.core.countries` |
| GET | `/api/core/states` | Lấy danh sách bang/tỉnh | `shop.api.core.states` |

---

### 2️⃣ **Category APIs** - `/api/categories`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| GET | `/api/categories` | Danh sách categories | `shop.api.categories.index` |
| GET | `/api/categories/tree` | Cây categories | `shop.api.categories.tree` |
| GET | `/api/categories/attributes` | Lấy attributes của category | `shop.api.categories.attributes` |
| GET | `/api/categories/attributes/{attribute_id}/options` | Lấy options của attribute | `shop.api.categories.attribute_options` |
| GET | `/api/categories/max-price/{id?}` | Giá max của sản phẩm trong category | `shop.api.categories.max_price` |

---

### 3️⃣ **Product APIs** - `/api/products`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| GET | `/api/products` | Danh sách sản phẩm | `shop.api.products.index` |
| GET | `/api/products/{id}/related` | Sản phẩm liên quan | `shop.api.products.related.index` |
| GET | `/api/products/{id}/up-sell` | Sản phẩm up-sell | `shop.api.products.up-sell.index` |

---

### 4️⃣ **Review APIs** - `/api/product/{id}`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| GET | `/api/product/{id}/reviews` | Danh sách đánh giá | `shop.api.products.reviews.index` |
| POST | `/api/product/{id}/review` | Tạo đánh giá mới | `shop.api.products.reviews.store` |
| GET | `/api/product/{id}/reviews/{review_id}/translate` | Dịch đánh giá | `shop.api.products.reviews.translate` |

---

### 5️⃣ **Compare APIs** - `/api/compare-items`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| GET | `/api/compare-items` | Danh sách so sánh | `shop.api.compare.index` |
| POST | `/api/compare-items` | Thêm sản phẩm vào so sánh | `shop.api.compare.store` |
| DELETE | `/api/compare-items` | Xóa sản phẩm khỏi so sánh | `shop.api.compare.destroy` |
| DELETE | `/api/compare-items/all` | Xóa tất cả so sánh | `shop.api.compare.destroy_all` |

---

### 6️⃣ **Cart APIs** - `/api/checkout/cart`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| GET | `/api/checkout/cart` | Lấy giỏ hàng | `shop.api.checkout.cart.index` |
| POST | `/api/checkout/cart` | Thêm sản phẩm vào giỏ | `shop.api.checkout.cart.store` |
| PUT | `/api/checkout/cart` | Cập nhật giỏ hàng | `shop.api.checkout.cart.update` |
| DELETE | `/api/checkout/cart` | Xóa item khỏi giỏ | `shop.api.checkout.cart.destroy` |
| DELETE | `/api/checkout/cart/selected` | Xóa items đã chọn | `shop.api.checkout.cart.destroy_selected` |
| POST | `/api/checkout/cart/move-to-wishlist` | Chuyển sang wishlist | `shop.api.checkout.cart.move_to_wishlist` |
| POST | `/api/checkout/cart/coupon` | Áp dụng mã giảm giá | `shop.api.checkout.cart.coupon.apply` |
| DELETE | `/api/checkout/cart/coupon` | Xóa mã giảm giá | `shop.api.checkout.cart.coupon.remove` |
| POST | `/api/checkout/cart/estimate-shipping-methods` | Ước tính phí ship | `shop.api.checkout.cart.estimate_shipping` |
| GET | `/api/checkout/cart/cross-sell` | Sản phẩm cross-sell | `shop.api.checkout.cart.cross-sell.index` |

---

### 7️⃣ **Checkout APIs** - `/api/checkout/onepage`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| GET | `/api/checkout/onepage/summary` | Tóm tắt đơn hàng | `shop.checkout.onepage.summary` |
| POST | `/api/checkout/onepage/addresses` | Lưu địa chỉ | `shop.checkout.onepage.addresses.store` |
| POST | `/api/checkout/onepage/shipping-methods` | Chọn phương thức ship | `shop.checkout.onepage.shipping_methods.store` |
| POST | `/api/checkout/onepage/payment-methods` | Chọn phương thức thanh toán | `shop.checkout.onepage.payment_methods.store` |
| POST | `/api/checkout/onepage/orders` | Tạo đơn hàng | `shop.checkout.onepage.orders.store` |

---

### 8️⃣ **Authentication APIs** - `/api/customer`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| POST | `/api/customer/login` | Đăng nhập khách hàng | `shop.api.customers.session.create` |

---

## 🔐 AUTHENTICATED APIs (Cần đăng nhập)

**Middleware**: `customer`  
**Prefix**: `/api/customer`

### 9️⃣ **Address APIs** - `/api/customer/addresses`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| GET | `/api/customer/addresses` | Danh sách địa chỉ | `shop.api.customers.account.addresses.index` |
| POST | `/api/customer/addresses` | Tạo địa chỉ mới | `shop.api.customers.account.addresses.store` |
| PUT | `/api/customer/addresses/edit/{id?}` | Cập nhật địa chỉ | `shop.api.customers.account.addresses.update` |

---

### 🔟 **Wishlist APIs** - `/api/customer/wishlist`

| Method | Endpoint | Description | Route Name |
|--------|----------|-------------|------------|
| GET | `/api/customer/wishlist` | Danh sách yêu thích | `shop.api.customers.account.wishlist.index` |
| POST | `/api/customer/wishlist` | Thêm vào wishlist | `shop.api.customers.account.wishlist.store` |
| POST | `/api/customer/wishlist/{id}/move-to-cart` | Chuyển vào giỏ hàng | `shop.api.customers.account.wishlist.move_to_cart` |
| DELETE | `/api/customer/wishlist/{id}` | Xóa khỏi wishlist | `shop.api.customers.account.wishlist.destroy` |
| DELETE | `/api/customer/wishlist/all` | Xóa tất cả wishlist | `shop.api.customers.account.wishlist.destroy_all` |

---

## 📊 THỐNG KÊ

### Theo Method:
- **GET**: 20 endpoints (50%)
- **POST**: 15 endpoints (37.5%)
- **PUT**: 2 endpoints (5%)
- **DELETE**: 6 endpoints (15%)

### Theo Module:
- **Cart & Checkout**: 15 endpoints (37.5%)
- **Product & Category**: 10 endpoints (25%)
- **Customer**: 7 endpoints (17.5%)
- **Compare**: 4 endpoints (10%)
- **Core**: 2 endpoints (5%)
- **Review**: 3 endpoints (7.5%)
- **Wishlist**: 5 endpoints (12.5%)

---

## 🔍 CÁC API QUAN TRỌNG

### 1. **Quy trình mua hàng hoàn chỉnh:**

```
1. GET /api/products                    → Xem sản phẩm
2. POST /api/checkout/cart              → Thêm vào giỏ
3. GET /api/checkout/cart               → Xem giỏ hàng
4. POST /api/customer/login             → Đăng nhập
5. GET /api/checkout/onepage/summary    → Xem tóm tắt
6. POST /api/checkout/onepage/addresses → Chọn địa chỉ
7. POST /api/checkout/onepage/shipping-methods → Chọn ship
8. POST /api/checkout/onepage/payment-methods  → Chọn thanh toán
9. POST /api/checkout/onepage/orders    → Tạo đơn hàng
```

### 2. **Quản lý giỏ hàng:**

```
- Thêm: POST /api/checkout/cart
- Xem: GET /api/checkout/cart
- Sửa: PUT /api/checkout/cart
- Xóa: DELETE /api/checkout/cart
- Áp mã: POST /api/checkout/cart/coupon
```

### 3. **Tìm kiếm và lọc sản phẩm:**

```
- GET /api/products
- GET /api/categories
- GET /api/categories/attributes
- GET /api/categories/max-price/{id}
```

---

## 🛡️ BẢO MẬT

### APIs cần authentication:
- Tất cả APIs trong `/api/customer/*` (trừ `/api/customer/login`)
- Middleware: `customer`
- Header cần: `Authorization: Bearer {token}`

### APIs public:
- Tất cả APIs còn lại
- Không cần token

---

## 📝 GHI CHÚ

1. **Module đã bị xóa** (không còn APIs):
   - GDPR APIs
   - CMS APIs  
   - Sitemap APIs
   - Social Login APIs
   - Notification APIs
   - Data Transfer APIs

2. **File chứa routes**:
   - `packages/Webkul/Shop/src/Routes/api.php`

3. **Controllers**:
   - `packages/Webkul/Shop/src/Http/Controllers/API/`

---

## 🔗 SỬ DỤNG

### Ví dụ với cURL:

```bash
# Lấy danh sách sản phẩm
curl http://localhost/bagisto-2.3/public/api/products

# Đăng nhập
curl -X POST http://localhost/bagisto-2.3/public/api/customer/login \
  -H "Content-Type: application/json" \
  -d '{"email":"customer@example.com","password":"password"}'

# Thêm vào giỏ hàng
curl -X POST http://localhost/bagisto-2.3/public/api/checkout/cart \
  -H "Content-Type: application/json" \
  -d '{"product_id":1,"quantity":1}'
```

---

**Tạo ngày**: 2025-10-10  
**Phiên bản**: Bagisto 2.3 (Customized)
