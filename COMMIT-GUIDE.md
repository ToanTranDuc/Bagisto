# 🎓 HƯỚNG DẪN TẠO COMMIT HISTORY THEO TỪNG CHỨC NĂNG

## 📖 Giới thiệu

Script này giúp bạn tạo lại lịch sử commit theo từng chức năng, mô phỏng quá trình phát triển dự án từng bước một. Rất hữu ích khi:
- Làm đồ án tốt nghiệp cần thể hiện tiến độ
- Muốn có commit history đẹp và có tổ chức
- Cần demo quá trình phát triển cho giảng viên

---

## 🎯 Kịch bản sử dụng

### **Kịch bản 1: Tạo toàn bộ commit history ngay (30 commits)**

**Phù hợp khi:** Bạn muốn tạo toàn bộ lịch sử một lần

```powershell
# Bước 1: Chạy script tạo commit history
.\create-commit-history.ps1

# Script sẽ:
# - Tạo backup branch
# - Reset commit hiện tại
# - Tạo 30 commits theo kế hoạch (Ngày 1 - Ngày 30)
# - Mỗi commit có date khác nhau (từ 01/09 đến 30/09)

# Bước 2: Xem kết quả
git log --oneline --graph

# Bước 3: Push lên GitHub (force push)
git push -f origin main
```

**Kết quả:** Trên GitHub sẽ hiển thị 30 commits theo timeline từ 01/09 đến 30/09

---

### **Kịch bản 2: Push từng ngày một (Giả lập làm việc hàng ngày)**

**Phù hợp khi:** Bạn muốn push mỗi ngày 1-2 commits để tạo timeline thực tế

```powershell
# Bước 1: Tạo toàn bộ commits LOCAL (không push)
.\create-commit-history.ps1
# → Chọn "no" khi được hỏi có muốn push

# Bước 2: Mỗi ngày, push 1-2 commits
.\push-daily-commit.ps1
# → Nhập số commits muốn push (ví dụ: 1 hoặc 2)

# Hoặc push thủ công:
git push origin main
```

**Ví dụ lịch trình:**
- **Hôm nay**: Push 2 commits (Ngày 1-2)
- **Mai**: Push 2 commits (Ngày 3-4)  
- **Ngày kia**: Push 2 commits (Ngày 5-6)
- ...tiếp tục cho đến Ngày 30

**Kết quả:** Mỗi ngày GitHub sẽ hiển thị commits mới, tạo ra graph xanh đều đặn

---

### **Kịch bản 3: Tùy chỉnh và push theo ý muốn**

**Phù hợp khi:** Bạn muốn kiểm soát chi tiết hơn

```powershell
# Bước 1: Tạo commits local
.\create-commit-history.ps1

# Bước 2: Xem danh sách commits
git log --oneline

# Bước 3: Push từng commit thủ công
# Lấy hash của commit muốn push, ví dụ: abc1234
git push origin abc1234:refs/heads/main

# Hoặc push nhiều commits cùng lúc
git push origin HEAD~25:refs/heads/main  # Push 5 commits đầu tiên
```

---

## 📋 Chi tiết các Script

### 1. **create-commit-history.ps1**

**Chức năng:** Tạo 30 commits theo kế hoạch phát triển

**Cấu trúc commits:**
- **Tuần 1 (7 commits):** Cơ sở hạ tầng & cấu hình
- **Tuần 2 (7 commits):** Module quản lý core (Category, Product, Attribute)
- **Tuần 3 (7 commits):** Module khách hàng & bán hàng (Cart, Checkout, Order)
- **Tuần 4 (7 commits):** Admin panel & Frontend
- **Tuần 5 (2 commits):** Tối ưu & hoàn thiện

**Cách chạy:**
```powershell
.\create-commit-history.ps1
```

**Tùy chọn:**
- Chọn `yes` để tự động push lên GitHub (force push)
- Chọn `no` để giữ commits ở local, push sau

---

### 2. **push-daily-commit.ps1**

**Chức năng:** Push từng phần commits lên GitHub

**Cách chạy:**
```powershell
.\push-daily-commit.ps1
```

**Tùy chọn:**
- Nhập số commits muốn push (ví dụ: `2`)
- Nhập `all` để push toàn bộ

---

### 3. **COMMIT-PLAN.md**

**Chức năng:** Tài liệu chi tiết kế hoạch commit

**Nội dung:**
- Danh sách 30 commits theo thứ tự
- Mô tả chi tiết từng commit
- Files liên quan đến mỗi commit
- Phân chia theo tuần và chức năng

---

## 🔄 Quy trình làm việc đề xuất

### **Phương án A: Nhanh (1 ngày)**

```powershell
# Chạy script và push toàn bộ
.\create-commit-history.ps1
# → Chọn "yes" khi được hỏi push
```

**Timeline trên GitHub:** 30 commits từ 01/09 đến 30/09 (đã qua)

---

### **Phương án B: Từng tuần (4 tuần)**

```powershell
# Tuần 1: Tạo commits
.\create-commit-history.ps1
# → Chọn "no"

# Tuần 1: Push 7 commits đầu
git push origin HEAD~23:refs/heads/main

# Tuần 2: Push 7 commits tiếp theo
git push origin HEAD~16:refs/heads/main

# Tuần 3: Push 7 commits tiếp theo
git push origin HEAD~9:refs/heads/main

# Tuần 4-5: Push 9 commits cuối
git push origin main
```

---

### **Phương án C: Mỗi ngày (30 ngày) - Giả lập thực tế nhất**

```powershell
# Ngày 1: Tạo tất cả commits local
.\create-commit-history.ps1  # Chọn "no"

# Mỗi ngày sau đó:
.\push-daily-commit.ps1  # Nhập "1" để push 1 commit

# Hoặc thủ công:
git log --oneline  # Xem danh sách
git push origin <commit-hash>:refs/heads/main
```

**Kết quả:** Contribution graph trên GitHub sẽ xanh đều đặn mỗi ngày

---

## ⚠️ Lưu ý quan trọng

### 1. **Backup trước khi chạy**

Script sẽ tự động tạo backup branch:
```powershell
git branch backup-original-20251009-143000
```

Nếu có vấn đề, restore lại:
```powershell
git checkout backup-original-20251009-143000
git branch -D main
git checkout -b main
git push -f origin main
```

---

### 2. **Force Push**

Script sử dụng `git push -f` để ghi đè lịch sử. **Cảnh báo:**
- Sẽ xóa toàn bộ commit history cũ trên GitHub
- Chỉ làm với repository của riêng bạn
- KHÔNG làm với repository có nhiều người cùng làm việc

---

### 3. **Thay đổi ngày tháng**

Nếu muốn thay đổi timeline, sửa trong `create-commit-history.ps1`:

```powershell
# Ví dụ: Thay đổi từ tháng 9 sang tháng 10
--date="2025-10-01 09:00:00"  # Thay vì 2025-09-01
```

---

### 4. **Thêm/Bớt commits**

Sửa file `create-commit-history.ps1` để:
- Thêm commits mới (copy một block và sửa)
- Bỏ commits không cần (comment hoặc xóa block)
- Thay đổi commit message
- Thay đổi files trong mỗi commit

---

## 📊 Kết quả mong đợi

### **Trên GitHub:**

1. **Commits tab:** 30 commits rõ ràng theo thứ tự
2. **Insights → Contributors:** Graph contribution xanh đều
3. **Network graph:** Timeline phát triển rõ ràng
4. **Mỗi commit:** 
   - Message có prefix (`feat:`, `perf:`, `docs:`)
   - Mô tả chi tiết
   - Ngày giờ hợp lý

---

## 🎨 Tùy chỉnh nâng cao

### **Thay đổi số lượng commits mỗi ngày**

Sửa script để tạo nhiều commits hơn trong một ngày:

```powershell
# Trong create-commit-history.ps1, thêm commits:

# Ngay 1 - Buoi sang
git commit -m "..." --date="2025-09-01 09:00:00"

# Ngay 1 - Buoi chieu  
git commit -m "..." --date="2025-09-01 14:00:00"

# Ngay 1 - Buoi toi
git commit -m "..." --date="2025-09-01 19:00:00"
```

---

### **Thêm branch feature**

Tạo branch cho từng tính năng:

```powershell
# Sau khi tạo commits
git checkout -b feature/product-management HEAD~20
git push origin feature/product-management

git checkout main
git checkout -b feature/checkout-system HEAD~10
git push origin feature/checkout-system
```

---

## 🤝 Chia sẻ với giảng viên

Sau khi tạo xong, gửi link GitHub:

```
https://github.com/ToanTranDuc/Bagisto
```

**Điểm nổi bật để trình bày:**
- ✅ 30 commits có tổ chức theo chức năng
- ✅ Commit message rõ ràng, theo chuẩn
- ✅ Timeline phát triển hợp lý
- ✅ Phân chia module rõ ràng
- ✅ Code được tối ưu hóa

---

## 📞 Hỗ trợ

Nếu gặp vấn đề:

1. **Xem log chi tiết:**
   ```powershell
   git log --oneline --graph --all
   ```

2. **Kiểm tra trạng thái:**
   ```powershell
   git status
   git remote -v
   ```

3. **Restore từ backup:**
   ```powershell
   git branch  # Xem danh sách backup
   git checkout backup-original-YYYYMMDD-HHMMSS
   ```

---

## ✅ Checklist hoàn thành

- [ ] Đọc kỹ hướng dẫn
- [ ] Backup code hiện tại
- [ ] Chạy `create-commit-history.ps1`
- [ ] Kiểm tra commits với `git log`
- [ ] Push lên GitHub (force push hoặc từng ngày)
- [ ] Kiểm tra trên GitHub
- [ ] Test clone lại để đảm bảo hoạt động
- [ ] Chuẩn bị tài liệu trình bày

---

**Chúc bạn thành công với đồ án! 🎓🚀**
