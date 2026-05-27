# QLCVApp (FS + DB)

- .NET Framework 4.8 WinForms
- Tìm kiếm DB (bảng DonHang) hoặc duyệt thư mục KH (FS mode)
- Khi checkbox "Tìm theo thư mục KH (FS)" được bật, bảng trái hiển thị cây thư mục của khách hàng.
- Enter để tìm, copy bằng Ctrl+C trong lưới, double‑click để mở thư mục/file.

## Cấu hình
- App.config: sửa `connectionStrings` và `RootLabelPath`.
- Build: mở `QLCVApp.sln` bằng Visual Studio 2019/2022, chọn Release, Build.