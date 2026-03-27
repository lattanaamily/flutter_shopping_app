import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
   Widget blockLopHoc({
      required String tenMon,
      required String maLop,
      required String soHocVien,
      required Color mauNen,
      required IconData iconTrangTri,
    }) {
      return Container(
        // Tạo khoảng cách giữa các khối
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        height: 160, // Chiều cao cố định cho giống trong ảnh
        decoration: BoxDecoration(
          color: mauNen, // Màu nền
          borderRadius: BorderRadius.circular(20), // Bo tròn góc
          boxShadow: [
            // Đổ bóng nhẹ cho đẹp
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // 1. Nội dung chữ
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tenMon,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2, // Tối đa 2 dòng
                  overflow: TextOverflow.ellipsis, // Dài quá thì hiện dấu ...
                ),
                const SizedBox(height: 8),
                Text(
                  maLop,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const Spacer(), // Đẩy dòng số lượng học viên xuống đáy
                Row(
                  children: [
                    const Icon(Icons.people_alt_outlined, color: Colors.white, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      soHocVien,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                )
              ],
            ),
            // 2. Icon trang trí mờ mờ góc phải (Giống cái mũ tốt nghiệp/huy chương)
            Positioned(
              right: -10,
              bottom: -10,
              child: Icon(
                iconTrangTri,
                size: 80,
                color: Colors.white.withOpacity(0.2), // Làm mờ đi
              ),
            ),
            // 3. Dấu 3 chấm góc trên phải
            const Positioned(
              top: 0,
              right: 0,
              child: Icon(Icons.more_horiz, color: Colors.white),
            )
          ],
        ),
      );
    }

    // --- SỬ DỤNG BLOCK ĐỂ TẠO GIAO DIỆN ---
    return Scaffold(
      backgroundColor: Colors.white, // Màu nền của cả màn hình
      appBar: AppBar(
        title: const Text("Các khóa học của tôi", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0, // Bỏ bóng của AppBar
      ),
      body: ListView(
        padding: const EdgeInsets.all(16), // Cách lề màn hình 16px
        children: [
          // GỌI BLOCK LẦN 1: Môn XML (Màu xám đen)
          blockLopHoc(
            tenMon: "XML và ứng dụng",
            maLop: "2025-2026.1.TIN4583.001",
            soHocVien: "58 học viên",
            mauNen: const Color(0xFF455A64), // Mã màu xám xanh
            iconTrangTri: Icons.verified,
          ),

          // GỌI BLOCK LẦN 2: Môn Lập trình di động (Màu cam đất)
          blockLopHoc(
            tenMon: "Lập trình ứng dụng cho các thiết bị di động",
            maLop: "2025-2026.1.TIN4403.006",
            soHocVien: "55 học viên",
            mauNen: const Color(0xFFD86445), // Mã màu cam
            iconTrangTri: Icons.book,
          ),
          blockLopHoc(
            tenMon: "Lập trình ứng dụng cho các thiết bị di động",
            maLop: "2025-2026.1.TIN4403.005",
            soHocVien: "52 học viên",
            mauNen: const Color(0xFF455A64), 
            iconTrangTri: Icons.table_bar,
          ),

          // GỌI BLOCK LẦN 3: Môn khác (Màu xanh dương)
          blockLopHoc(
            tenMon: "Lập trình ứng dụng cho các thiết bị di động",
            maLop: "2025-2026.1.TIN4403.004",
            soHocVien: "50 học viên",
            mauNen: const Color(0xFF2864C6), // Mã màu xanh dương
            iconTrangTri: Icons.school,
          ),
          
          // GỌI BLOCK LẦN 4: (Màu xám)
          blockLopHoc(
            tenMon: "Lập trình ứng dụng cho các thiết bị di động",
            maLop: "2025-2026.1.TIN4403.003",
            soHocVien: "52 học viên",
            mauNen: const Color(0xFF37474F), 
            iconTrangTri: Icons.emoji_events,
          ),
        ],
      ),
    );
  }
}
