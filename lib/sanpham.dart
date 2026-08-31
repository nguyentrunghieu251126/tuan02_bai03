import 'dart:io';

class SanPham {
  // Khai báo thuộc tính mã sản phẩm
  String maSP = "";

  // Khai báo thuộc tính tên sản phẩm
  String tenSP = "";

  // Khai báo thuộc tính giá sản phẩm
  double giaSP = 1;

  // Khai báo thuộc tính giảm giá
  double giamGiaSP = 1;

  // Khai báo phương thức khởi tạo mặt định
  SanPham();

  // Khai báo phương thức khởi tạo đầy đủ tham số
  SanPham.full(this.maSP, this.tenSP, this.giaSP, this.giamGiaSP);

  // Khai báo hành vi nhập dữ liệu
  void input() {
    stdout.write("\nNhập mã sản phẩm: ");
    maSP = stdin.readLineSync()!;
    stdout.write("Nhập tên sản phẩm: ");
    tenSP = stdin.readLineSync()!;
    stdout.write("Nhập giá sản phẩm: ");
    giaSP = double.tryParse(stdin.readLineSync()!) ?? 1;
    stdout.write("Nhập số tiền được giảm của sản phẩm: ");
    giamGiaSP = double.tryParse(stdin.readLineSync()!) ?? 1;
  }

  // Khai báo hành vi xuất dữ liệu
  void output() {
    print("\nMã sản phẩm: $maSP");
    print("Tên sản phẩm: $tenSP");
    print("Giá sản phẩm: $giaSP");
    print("Giảm giá: $giamGiaSP");
  }
}
