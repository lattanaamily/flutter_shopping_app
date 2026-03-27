import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Widget titleSection = Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            // Cột chứa: Tên hồ + Địa điểm
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Oeschinen Lake Campground',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  'Kandersteg, Switzerland',
                  style: TextStyle(color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          // Ngôi sao và số lượt thích
          Icon(Icons.star, color: Colors.red[500]),
          const Text('41'),
        ],
      ),
    );

    // --- KHAI BÁO HÀM HỖ TRỢ TẠO NÚT (Để dùng cho Block 2) ---
    // Vì 3 nút giống hệt nhau về cấu trúc, ta viết hàm để đỡ code lặp lại
    Column _buildButtonColumn(Color color, IconData icon, String label) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          Container(
            margin: const EdgeInsets.only(top: 8),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: color,
              ),
            ),
          ),
        ],
      );
    }

    // --- KHAI BÁO BLOCK 2: NÚT BẤM ---
    Color color = Theme.of(context).primaryColor; // Lấy màu chính của App
    
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Chia đều khoảng cách
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );

    // --- KHAI BÁO BLOCK 3: VĂN BẢN MÔ TẢ ---
    Widget textSection = Padding(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese '
        'Alps. Situated 1,578 meters above sea level, it is one of the '
        'larger Alpine Lakes. A gondola ride from Kandersteg, followed by a '
        'half-hour walk through pastures and pine forest, leads you to the '
        'lake, which warms to 20 degrees Celsius in the summer. Activities '
        'enjoyed here include rowing, and riding the summer toboggan run.',
        softWrap: true,
      ),
    );

    // --- GHÉP CÁC BLOCK LẠI VÀO MÀN HÌNH CHÍNH ---
    return Scaffold(
      // Dùng ListView để cuộn được nếu màn hình nhỏ
      body: ListView(
        children: [
          // Block 0: Ảnh (Code trực tiếp hoặc tách ra cũng được)
          Image.network(
            'https://raw.githubusercontent.com/flutter/website/main/examples/layout/lakes/step5/images/lake.jpg',
            width: 600,
            height: 240,
            fit: BoxFit.cover,
          ),
          
          titleSection,  // Gọi Block 1
          buttonSection, // Gọi Block 2
          textSection,   // Gọi Block 3
        ],
      ),
    );
  }
}
