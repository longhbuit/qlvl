# 📘 THIẾT KẾ HỆ THỐNG QUẢN LÝ NHẬP – XUẤT VẬT TƯ
*(Đề 3 – Cơ Sở Dữ Liệu Phân Tán)*

---

# 1. MỤC TIÊU HỆ THỐNG

Hệ thống cần xây dựng nhằm quản lý toàn bộ quy trình nhập – xuất vật tư của doanh nghiệp theo mô hình cơ sở dữ liệu phân tán.

Ứng dụng phải đáp ứng:

- Quản lý danh mục nhân viên, kho, vật tư.
- Xử lý nghiệp vụ: đơn đặt hàng, phiếu nhập, phiếu xuất.
- Cơ chế phân quyền theo nhóm người dùng.
- Hỗ trợ báo cáo đa mức (theo chi nhánh hoặc toàn công ty).
- Dữ liệu phân tán theo chi nhánh.

---

# 2. THIẾT KẾ CƠ SỞ DỮ LIỆU

## 2.1. Danh sách bảng

| Bảng | Mô tả |
|------|-------|
| **ChiNhanh** | Danh sách chi nhánh |
| **NhanVien** | Nhân viên thuộc từng chi nhánh |
| **Kho** | Kho vật tư của từng chi nhánh |
| **VatTu** | Danh mục vật tư |
| **DatHang** | Đơn đặt hàng |
| **CTDDH** | Chi tiết đơn đặt hàng |
| **PhieuNhap** | Phiếu nhập |
| **CTPN** | Chi tiết phiếu nhập |
| **PhieuXuat** | Phiếu xuất |
| **CTPX** | Chi tiết phiếu xuất |

---

# 3. SƠ ĐỒ ERD

```mermaid
erDiagram

    CHINHANH ||--o{ NHANVIEN : "1-n"
    CHINHANH ||--o{ KHO : "1-n"

    NHANVIEN ||--o{ DATHANG : "1-n"
    NHANVIEN ||--o{ PHIEUNHAP : "1-n"
    NHANVIEN ||--o{ PHIEUXUAT : "1-n"

    KHO ||--o{ DATHANG : "1-n"
    KHO ||--o{ PHIEUNHAP : "1-n"
    KHO ||--o{ PHIEUXUAT : "1-n"

    DATHANG ||--o{ CTDDH : "1-n"
    VATTU ||--o{ CTDDH : "1-n"

    PHIEUNHAP ||--o{ CTPN : "1-n"
    VATTU ||--o{ CTPN : "1-n"

    PHIEUXUAT ||--o{ CTPX : "1-n"
    VATTU ||--o{ CTPX : "1-n"

    CHINHANH {
        nchar(10) MACN
        nvarchar(100) TenCN
        nvarchar(100) DiaChi
        nvarchar(15) SoDT
    }

    NHANVIEN {
        int MANV
        nvarchar(40) HO
        nvarchar(10) TEN
        nvarchar(100) DIACHI
        datetime NGAYSINH
        float LUONG
        nchar(10) MACN
    }

    KHO {
        nchar(4) MAKHO
        nvarchar(30) TENKHO
        nvarchar(100) DIACHI
        nchar(10) MACN
    }

    VATTU {
        nchar(4) MAVT
        nvarchar(30) TENVT
        nvarchar(15) DVT
    }

    DATHANG {
        nchar(8) MasoDDH
        datetime NGAY
        nvarchar(100) NhaCC
        int MANV
        nchar(4) MAKHO
    }

    CTDDH {
        nchar(8) MasoDDH
        nchar(4) MAVT
        int SOLUONG
        float DONGIA
    }

    PHIEUNHAP {
        nchar(8) MAPN
        datetime NGAY
        nchar(8) MasoDDH
        int MANV
        nchar(4) MAKHO
    }

    CTPN {
        nchar(8) MAPN
        nchar(4) MAVT
        int SOLUONG
        float DONGIA
    }

    PHIEUXUAT {
        nchar(8) MAPX
        datetime NGAY
        nvarchar(100) HOTENKH
        int MANV
        nchar(4) MAKHO
    }

    CTPX {
        nchar(8) MAPX
        nchar(4) MAVT
        int SOLUONG
        float DONGIA
    }
```

---

# 4. RÀNG BUỘC NGHIỆP VỤ

## 4.1. Quy tắc phiếu nhập
- Chỉ lập khi có **Đơn đặt hàng**.
- Không nhập vượt số lượng đặt.
- Mỗi đơn đặt hàng chỉ có **01 phiếu nhập**.

## 4.2. Quy tắc phiếu xuất
- Kiểm tra số lượng tồn kho trước khi xuất (nếu áp dụng).

## 4.3. Quy tắc theo chi nhánh
- Nhân viên CN nào chỉ được tạo phiếu thuộc CN đó.
- Không xem dữ liệu CN khác (trừ nhóm Công Ty).

---

# 5. MÔ HÌNH PHÂN TÁN DỮ LIỆU

## 5.1. Sơ đồ phân tán

```mermaid
flowchart LR
    A[Server 1 - CN1] -->|Chứa| D1[ĐĐH, PN, PX của CN1]
    B[Server 2 - CN2] -->|Chứa| D2[ĐĐH, PN, PX của CN2]
    C[Server 3 - Chung] -->|Chứa| D3[NV, Kho CN1 & CN2]

    C -->|Dữ liệu dùng chung| A
    C -->|Dữ liệu dùng chung| B
```

## 5.2. Phân chia bảng theo server

| Server | Chứa bảng |
|--------|-----------|
| **Server 1 (CN1)** | DatHang CN1, CTDDH CN1, PhieuNhap CN1, CTPN CN1, PhieuXuat CN1, CTPX CN1 |
| **Server 2 (CN2)** | Tương tự CN2 |
| **Server 3 (Chung)** | ChiNhanh, NhanVien, Kho |

---

# 6. THIẾT KẾ MODULE ỨNG DỤNG

## 6.1. Form quản lý Nhân viên
- Thêm / Xóa / Ghi / Undo / Reload
- Chuyển chi nhánh
- Chỉ hiển thị nhân viên thuộc chi nhánh hiện tại

## 6.2. Form quản lý Kho
- Thêm / Xóa / Ghi / Undo / Reload
- Kho thuộc CN nào → CN đó quản lý

## 6.3. Form quản lý Vật tư
- Toàn công ty dùng chung
- Thêm / Xóa / Ghi / Undo / Reload

## 6.4. Form Đơn đặt hàng
- Lập ĐĐH theo CN của nhân viên
- Nhập chi tiết (CTDDH)
- Kiểm tra số lượng logic

## 6.5. Form Phiếu nhập / Phiếu xuất
- Phiếu nhập bắt buộc phải có ĐĐH
- Không nhập vượt số lượng đặt
- Phiếu xuất ghi nhận thông tin khách hàng + vật tư xuất

---

# 7. PHÂN QUYỀN HỆ THỐNG

| Nhóm | Quyền |
|------|--------|
| **Công Ty** | Xem toàn công ty, chuyển chi nhánh, xem báo cáo, tạo login CôngTy |
| **Chi Nhánh** | Toàn quyền trong CN, tạo login ChiNhánh và User |
| **User** | Chỉ CRUD dữ liệu, không tạo tài khoản |

---

# 8. BÁO CÁO

## 8.1. Danh sách nhân viên
- Sắp xếp theo Tên + Họ.
- Hiển thị theo quyền đăng nhập.

## 8.2. Danh mục vật tư
- Sắp xếp theo tên tăng dần.

## 8.3. Bảng kê nhập/xuất theo tháng
- Tổng SL và trị giá trong khoảng thời gian.

## 8.4. Đơn đặt hàng chưa có phiếu nhập
- Mã ĐĐH, Ngày, NCC, Nhân viên, Vật tư, SL, Đơn giá.

## 8.5. Hoạt động nhân viên theo tháng
- Tổng hợp chứng từ theo tháng.

## 8.6. Tổng hợp nhập xuất
```
Ngày | Nhập | % | Xuất | %
Cộng tổng nhập – tổng xuất
```

---

# 9. KẾT LUẬN

Tài liệu này dùng để:
- Thiết kế database MSSQL
- Viết stored procedure
- Xây dựng giao diện WinForm
- Tạo báo cáo chuẩn

---
