import 'dart:io';

import 'sanpham.dart';

// Khai báo hành vi đọc file
Future<List<SanPham>> readFile(String filename) async {
  // Khai báo danh sách sản phẩm
  List<SanPham> list = [];

  // Đọc file
  try {
    List<String> lines = await File(filename).readAsLines();
    for (String line in lines) {
      List<String> path = line.split("#");
      if (path.length == 4) {
        String maSP = path[0].trim();
        String tenSP = path[1].trim();
        double giaSP = double.tryParse(path[2].trim()) ?? 1;
        double giamGiaSP = double.tryParse(path[3].trim()) ?? 1;

        // Kiểm tra mã và tên sản phẩm không được rỗng
        if (maSP.isNotEmpty && tenSP.isNotEmpty) {
          list.add(SanPham.full(maSP, tenSP, giaSP, giamGiaSP));
        }
      }
    }
  } catch (e) {
    print("Lỗi đọc file $e");
  }
  return list;
}

void main() async {
  List<SanPham> ds = await readFile('lib/sanpham.txt');
  print("Đọc dữ liệu từ file: ");
  for (SanPham x in ds) {
    x.output();
  }
}
