# 📋 DANH SÁCH API ROUTES - BAGISTO 2.3

## Tổng quan
- **Tổng số**: 42 APIs
- **Public**: 34 APIs (không cần đăng nhập)
- **Authenticated**: 8 APIs (cần đăng nhập)
- **Base URL**: `/api`

---

## 📊 Bảng đầy đủ

| STT | Method | Endpoint | Nhóm | Auth | Mô tả |
|-----|--------|----------|------|------|-------|
| 1 | GET | `/api/core/countries` | Core | ❌ | Lấy danh sách quốc gia |
| 2 | GET | `/api/core/states` | Core | ❌ | Lấy danh sách bang/tỉnh |
| 3 | GET | `/api/categories` | Category | ❌ | Danh sách categories |
| 4 | GET | `/api/categories/tree` | Category | ❌ | Cây categories (nested) |
| 5 | GET | `/api/categories/attributes` | Category | ❌ | Lấy attributes của category |
| 6 | GET | `/api/categories/attributes/{id}/options` | Category | ❌ | Lấy options của attribute |
| 7 | GET | `/api/categories/max-price/{id?}` | Category | ❌ | Giá max của sản phẩm |
| 8 | GET | `/api/products` | Product | ❌ | Danh sách sản phẩm |
| 9 | GET | `/api/products/{id}/related` | Product | ❌ | Sản phẩm liên quan |
| 10 | GET | `/api/products/{id}/up-sell` | Product | ❌ | Sản phẩm up-sell |
| 11 | GET | `/api/product/{id}/reviews` | Review | ❌ | Danh sách đánh giá |
| 12 | POST | `/api/product/{id}/review` | Review | ❌ | Tạo đánh giá mới |
| 13 | GET | `/api/product/{id}/reviews/{review_id}/translate` | Review | ❌ | Dịch đánh giá |
| 14 | GET | `/api/compare-items` | Compare | ❌ | Danh sách so sánh |
| 15 | POST | `/api/compare-items` | Compare | ❌ | Thêm vào so sánh |
| 16 | DELETE | `/api/compare-items` | Compare | ❌ | Xóa khỏi so sánh |
| 17 | DELETE | `/api/compare-items/all` | Compare | ❌ | Xóa tất cả so sánh |
| 18 | GET | `/api/checkout/cart` | Cart | ❌ | Lấy thông tin giỏ hàng |
| 19 | POST | `/api/checkout/cart` | Cart | ❌ | Thêm sản phẩm vào giỏ |
| 20 | PUT | `/api/checkout/cart` | Cart | ❌ | Cập nhật giỏ hàng |
| 21 | DELETE | `/api/checkout/cart` | Cart | ❌ | Xóa item khỏi giỏ |
| 22 | DELETE | `/api/checkout/cart/selected` | Cart | ❌ | Xóa nhiều items đã chọn |
| 23 | POST | `/api/checkout/cart/move-to-wishlist` | Cart | ❌ | Chuyển sang wishlist |
| 24 | POST | `/api/checkout/cart/coupon` | Cart | ❌ | Áp dụng mã giảm giá |
| 25 | DELETE | `/api/checkout/cart/coupon` | Cart | ❌ | Xóa mã giảm giá |
| 26 | POST | `/api/checkout/cart/estimate-shipping-methods` | Cart | ❌ | Ước tính phí ship |
| 27 | GET | `/api/checkout/cart/cross-sell` | Cart | ❌ | Sản phẩm bán kèm |
| 28 | GET | `/api/checkout/onepage/summary` | Checkout | ❌ | Tóm tắt đơn hàng |
| 29 | POST | `/api/checkout/onepage/addresses` | Checkout | ❌ | Lưu địa chỉ |
| 30 | POST | `/api/checkout/onepage/shipping-methods` | Checkout | ❌ | Chọn phương thức ship |
| 31 | POST | `/api/checkout/onepage/payment-methods` | Checkout | ❌ | Chọn thanh toán |
| 32 | POST | `/api/checkout/onepage/orders` | Checkout | ❌ | Tạo đơn hàng |
| 33 | POST | `/api/customer/login` | Auth | ❌ | Đăng nhập khách hàng |
| 34 | GET | `/api/customer/addresses` | Customer | ✅ | Danh sách địa chỉ |
| 35 | POST | `/api/customer/addresses` | Customer | ✅ | Tạo địa chỉ mới |
| 36 | PUT | `/api/customer/addresses/edit/{id?}` | Customer | ✅ | Cập nhật địa chỉ |
| 37 | GET | `/api/customer/wishlist` | Customer | ✅ | Danh sách yêu thích |
| 38 | POST | `/api/customer/wishlist` | Customer | ✅ | Thêm vào wishlist |
| 39 | POST | `/api/customer/wishlist/{id}/move-to-cart` | Customer | ✅ | Chuyển vào giỏ hàng |
| 40 | DELETE | `/api/customer/wishlist/{id}` | Customer | ✅ | Xóa khỏi wishlist |
| 41 | DELETE | `/api/customer/wishlist/all` | Customer | ✅ | Xóa tất cả wishlist |

---

## 📈 Thống kê theo nhóm

| Nhóm | Số lượng |
|------|----------|
| Cart | 10 |
| Customer | 8 |
| Category | 5 |
| Checkout | 5 |
| Compare | 4 |
| Product | 3 |
| Review | 3 |
| Core | 2 |
| Auth | 1 |

---

## 🔑 Chú thích

- ❌ = Public API (không cần đăng nhập)
- ✅ = Authenticated API (cần token)
- **{id}** = Tham số động
- **{id?}** = Tham số tùy chọn

---

**File gốc**: `packages/Webkul/Shop/src/Routes/api.php`
