import 'package:flutter/material.dart';

class Htel extends StatelessWidget {
  const Htel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. Danh sách nội dung (ListView)
          ListView(
            padding: const EdgeInsets.only(top: 140), // Cách ra để không bị Search Bar đè
            children: [
              _buildFilterBar(),
              const Divider(height: 1),
              _buildHotelItem(
                name: 'ÊMM Hotel Hue',
                imageUrl: 'https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg',
                score: 9.1,
                reviewText: 'Tuyệt hảo',
                reviewCount: 677,
                location: 'Huế • Cách bạn 300m',
                price: 38,
                hasBreakfast: true,
              ),
              const Divider(),
              _buildHotelItem(
                name: 'LittleBloom homestay',
                imageUrl: 'https://images.pexels.com/photos/3754595/pexels-photo-3754595.jpeg',
                score: 10,
                reviewText: 'Xuất sắc',
                reviewCount: 4,
                location: 'Thôn Trường Giang • Cách bạn 300m',
                price: 15,
                isLimited: true,
              ),
              _buildHotelItem(
                name: "Amily homestay",
                imageUrl: 'https://images.pexels.com/photos/1571459/pexels-photo-1571459.jpeg', 
                score: 9.5, 
                reviewText: 'tot', 
                reviewCount: 10, 
                location: 'Vy da,Hue', 
                price: 50,
                hasBreakfast: true,
                isLimited: true,
                )
            ],
          ),

          // 2. Header màu xanh (Status bar giả)
          Container(
            height: 100,
            color: const Color(0xFF003580),
            padding: const EdgeInsets.only(bottom: 35, left: 50, right: 50),
            child: const Row(
              children: [
                Text("07:30", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                SizedBox(width: 8),
                Icon(Icons.notifications_active, color: Colors.white, size: 16),
                Spacer(),
                Icon(Icons.signal_cellular_4_bar, color: Colors.white, size: 16),
                SizedBox(width: 4),
                Icon(Icons.battery_full, color: Colors.white, size: 16),
              ],
            ),
          ),

          // 3. Thanh tìm kiếm (SearchBar) với viền vàng
          Positioned(
            top: 65,
            left: 15,
            right: 15,
            child: Container(
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: const Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Icon(Icons.arrow_back),
                  ),
                  Expanded(
                    child: Text(
                      "Tim khach san, homestay...",
                      style: TextStyle(fontSize: 13),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- HÀM XÂY DỰNG CÁC PHẦN CON (Để trong Class Htel) ---

  Widget _buildFilterBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(children: [Icon(Icons.swap_vert, size: 20), SizedBox(width: 4), Text("Sắp xếp")]),
          Row(children: [Icon(Icons.tune, size: 20), SizedBox(width: 4), Text("Lọc")]),
          Row(children: [Icon(Icons.map_outlined, size: 20), SizedBox(width: 4), Text("Bản đồ")]),
        ],
      ),
    );
  }

  Widget _buildHotelItem({
    required String name,
    required String imageUrl,
    required double score,
    required String reviewText,
    required int reviewCount,
    required String location,
    required int price,
    bool hasBreakfast = false,
    bool isLimited = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ảnh bên trái
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(imageUrl, width: 125, height: 160, fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(width: 125, height: 160, color: Colors.grey[200])),
              ),
              if (hasBreakfast)
                Positioned(
                  top: 0, left: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF008009),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(8)),
                    ),
                    child: const Text("Bao bữa sáng", style: TextStyle(color: Colors.white, fontSize: 10)),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          // Nội dung bên phải (Dùng Expanded để chống tràn)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
                    const Icon(Icons.favorite_border, size: 20),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFF003580), borderRadius: BorderRadius.circular(4)),
                      child: Text("$score", style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 6),
                    Text(reviewText, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Text(" · $reviewCount đánh giá", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(location, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                const SizedBox(height: 25),
                Align(
                  alignment: Alignment.centerRight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text("1 phòng riêng: 1 giường", style: TextStyle(fontSize: 12)),
                      Text("US\$$price", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                      const Text("Đã bao gồm thuế và phí", style: TextStyle(color: Colors.grey, fontSize: 11)),
                      if (isLimited) const Text("Chỉ còn 1 căn với giá này!", style: TextStyle(color: Colors.red, fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}