import 'dart:io';

import 'sanpham.dart';

// Hàm đọc file
Future<List<SanPham>> readFile(String fileName) async {
  List<SanPham> arrs = [];
  try {
    List<String> lines = await File(fileName).readAsLines();

    for (String line in lines) {
      List<String> parts = line.split('#');

      if (parts.length == 4) {
        String masp = parts[0].trim();
        String tensp = parts[1].trim();
        double giaban = double.parse(parts[2].trim());
        double giamgia = double.parse(parts[3].trim());

        arrs.add(SanPham.fullPara(masp, tensp, giaban, giamgia));
      }
    }
  } catch (e) {
    print('Lỗi khi đọc file: $e');
  }
  return arrs;
}

void main() async {
  List<SanPham> ds = await readFile('lib/sanpham.txt');

  print("Đọc dữ liệu từ file: ");
  for (SanPham x in ds) {
    x.showInfo();
  }
}
