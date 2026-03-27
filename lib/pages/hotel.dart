import 'package:flutter/material.dart';

class booking extends StatelessWidget {
  const booking({super.key});

  @override
  Widget build(BuildContext context) {
  return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: const [
          HotelCard(
            imageUrl: 'https://picsum.photos/300/400?1',
            name: 'ÊMM Hotel Hue',
            rating: '9.1',
            ratingText: 'Tuyệt hảo · 677 đánh giá',
            location: 'Huế · Cách bạn 300m',
            roomInfo:'1 phòng khách sạn: 1 giường đôi\nhoặc 2 giường đơn',
            price: 'US\$38',
          ),
          HotelCard(
            imageUrl: 'https://picsum.photos/300/400?2',
            name: 'LittleBloom homestay',
            rating: '10',
            ratingText: 'Xuất sắc · 4 đánh giá',
            location: 'Thôn Trường Giang · Cách bạn 300m',
            roomInfo: '1 phòng riêng: 1 giường',
            price: 'US\$15',
            warning:
                'Chỉ còn 1 căn với giá này trên Booking.com\n✓ Không cần thanh toán trước',
          ),
          HotelCard(
            imageUrl: 'https://picsum.photos/300/400?3',
            name: 'Mật Ong HOUSE',
            rating: '10',
            ratingText: 'Xuất sắc · 2 đánh giá',
            location: 'Huế · Cách bạn 350m',
            roomInfo: '1 phòng riêng: 1 giường',
            price: 'US\$13',
            warning:
                'Chỉ còn 2 căn với giá này trên Booking.com\n✓ Không cần thanh toán trước',
          ),
        ],
      ),
    );
  }
}

class HotelCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String rating;
  final String ratingText;
  final String location;
  final String roomInfo;
  final String price;
  final String? warning;

  const HotelCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.rating,
    required this.ratingText,
    required this.location,
    required this.roomInfo,
    required this.price,
    this.warning,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ẢNH
            ClipRRect(
  borderRadius: BorderRadius.circular(6),
  child: Stack(
    children: [
      Image.network(
        imageUrl,
        width: 120,
        height: 130,
        fit: BoxFit.cover,
      ),

      // NHÃN BAO BỮA SÁNG
      Positioned(
        top: 6,
        left: 6,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 6,
            vertical: 2,
          ),
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Text(
            'Bao bữa sáng',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ],
  ),
),


            const SizedBox(width: 8),

            /// NỘI DUNG
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// TÊN + TIM
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Icon(Icons.favorite_border, size: 20),
                    ],
                  ),

                  const SizedBox(height: 4),

                  /// ĐIỂM ĐÁNH GIÁ
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          rating,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        ratingText,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  /// VỊ TRÍ
                  Text(
                    location,
                    style: const TextStyle(fontSize: 12),
                  ),

                  const SizedBox(height: 4),

                  /// LOẠI PHÒNG
                  Text(
                    roomInfo,
                    style: const TextStyle(fontSize: 12),
                  ),

                  const SizedBox(height: 6),

                  /// GIÁ
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      price,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),

                  /// CẢNH BÁO ĐỎ
                  if (warning != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      warning!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}