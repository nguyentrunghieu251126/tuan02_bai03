// Nội dung file: lib/sanpham.dart

class SanPham {
  String masp;
  String tensp;
  double giaban;
  double giamgia;

  // Constructor khởi tạo
  SanPham.fullPara(this.masp, this.tensp, this.giaban, this.giamgia);

  // Phương thức in thông tin sản phẩm
  void showInfo() {
    print('Mã SP: $masp | Tên SP: $tensp | Giá: $giaban | Giảm giá: $giamgia');
  }
}
