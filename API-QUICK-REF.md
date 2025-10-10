# API ROUTES - QUICK REFERENCE

## 🎯 Core (2)
- GET `/api/core/countries`
- GET `/api/core/states`

## 📁 Categories (5)
- GET `/api/categories`
- GET `/api/categories/tree`
- GET `/api/categories/attributes`
- GET `/api/categories/attributes/{attribute_id}/options`
- GET `/api/categories/max-price/{id?}`

## 📦 Products (3)
- GET `/api/products`
- GET `/api/products/{id}/related`
- GET `/api/products/{id}/up-sell`

## ⭐ Reviews (3)
- GET `/api/product/{id}/reviews`
- POST `/api/product/{id}/review`
- GET `/api/product/{id}/reviews/{review_id}/translate`

## 🔄 Compare (4)
- GET `/api/compare-items`
- POST `/api/compare-items`
- DELETE `/api/compare-items`
- DELETE `/api/compare-items/all`

## 🛒 Cart (10)
- GET `/api/checkout/cart`
- POST `/api/checkout/cart`
- PUT `/api/checkout/cart`
- DELETE `/api/checkout/cart`
- DELETE `/api/checkout/cart/selected`
- POST `/api/checkout/cart/move-to-wishlist`
- POST `/api/checkout/cart/coupon`
- DELETE `/api/checkout/cart/coupon`
- POST `/api/checkout/cart/estimate-shipping-methods`
- GET `/api/checkout/cart/cross-sell`

## 💳 Checkout (5)
- GET `/api/checkout/onepage/summary`
- POST `/api/checkout/onepage/addresses`
- POST `/api/checkout/onepage/shipping-methods`
- POST `/api/checkout/onepage/payment-methods`
- POST `/api/checkout/onepage/orders`

## 🔐 Auth (1)
- POST `/api/customer/login`

## 👤 Customer - Addresses (3) 🔒
- GET `/api/customer/addresses`
- POST `/api/customer/addresses`
- PUT `/api/customer/addresses/edit/{id?}`

## ❤️ Customer - Wishlist (5) 🔒
- GET `/api/customer/wishlist`
- POST `/api/customer/wishlist`
- POST `/api/customer/wishlist/{id}/move-to-cart`
- DELETE `/api/customer/wishlist/{id}`
- DELETE `/api/customer/wishlist/all`

---

**Total**: 42 APIs  
**Public**: 34 APIs  
**Authenticated** 🔒: 8 APIs

**Base URL**: `/api`  
**File**: `packages/Webkul/Shop/src/Routes/api.php`
