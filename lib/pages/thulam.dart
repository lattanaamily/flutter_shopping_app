import 'package:flutter/material.dart';

void main() {
  runApp(kiki());
}

class kiki extends StatelessWidget {
  const kiki({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<String> classes = [
    "Bài tập 1",
    "Bài tập 2",
    "Bài tập 3",
    "Bài tập 4",
    "Bài tập 5",
    "Bài tập 6",
    "Bài tập 7",
    "Bài tập 8",
    "Bài tập 9",
  ];

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            children: [
              TextSpan(text: 'G', style: TextStyle(color: Colors.blue)),
              TextSpan(text: 'o', style: TextStyle(color: Colors.red)),
              TextSpan(text: 'o', style: TextStyle(color: Colors.amber)),
              TextSpan(text: 'g', style: TextStyle(color: Colors.blue)),
              TextSpan(text: 'l', style: TextStyle(color: Colors.green)),
              TextSpan(text: 'e', style: TextStyle(color: Colors.red)),
              TextSpan(text: ' Lớp Học', style: TextStyle(color: Colors.black)),
            ],
          ),
        ),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            Container(
              padding: EdgeInsets.only(left: 25, top: 25, bottom: 10),
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  children: [
                    TextSpan(text: 'G', style: TextStyle(color: Colors.blue)),
                    TextSpan(text: 'o', style: TextStyle(color: Colors.red)),
                    TextSpan(text: 'o', style: TextStyle(color: Colors.amber)),
                    TextSpan(text: 'g', style: TextStyle(color: Colors.blue)),
                    TextSpan(text: 'l', style: TextStyle(color: Colors.green)),
                    TextSpan(text: 'e', style: TextStyle(color: Colors.red)),
                    TextSpan(text: ' Lớp học', style: TextStyle(color: Colors.black)),
                  ],
                ),
              ),
            ),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Lớp học"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text("Lịch"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text("Thông báo"),
              trailing: const CircleAvatar(
                radius: 10,
                child: Text("11", style: TextStyle(fontSize: 12)),
              ),
              onTap: () {},
            ),

            const Divider(),

            const Padding(
              padding: EdgeInsets.all(10),
              child: Text("Danh sách bài tập"),
            ),

            ...classes.map((item) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.deepPurple.shade100,
                  child: Text(item[0]),
                ),
                title: Text(item),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        if (item == "Bài tập 1") {
                          return const Baitap1();
                        } else if (item == "Bài tập 2") {
                          return const Baitap2();
                        } else if (item == "Bài tập 3") {
                          return const BaiTap3();
                        } else if (item == "Bài tập 4") {
                          return const BaiTap4();
                        } else if (item == "Bài tập 5") {
                          return const BaiTap5();
                        } else if (item == "Bài tập 6") {
                          return const BaiTap6();
                        } else if (item == "Bài tập 7") {
                          return const BaiTap7();
                        } else if (item == "Bài tập 8") {
                          return const BaiTap8();
                        } else {
                          return const Scaffold(
                            body: Center(child: Text("Bài chưa có")),
                          );
                        }
                      }
                    ),
                  );
                },
              );
            }).toList(),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.link),
              title: const Text("Tệp ngoại tuyến"),
            ),

            ListTile(
              leading: const Icon(Icons.archive),
              title: const Text("Lớp học đã lưu trữ"),
            ),

            ListTile(
              leading: const Icon(Icons.folder),
              title: const Text("Thư mục của Lớp học"),
            ),

            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Cài đặt"),
            ),
          ],
        ),
      ),

      body: const Center(
        child: Text(
          "Theppanya Lattana - 22t1020809",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}

class Baitap1 extends StatelessWidget {
  const Baitap1({super.key});

  @override
  Widget build(BuildContext context) {
  return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: const [
          HotelCard(
            imageUrl: 'https://images.pexels.com/photos/1571460/pexels-photo-1571460.jpeg',
            name: 'ÊMM Hotel Hue',
            rating: '9.1',
            ratingText: 'Tuyệt hảo · 677 đánh giá',
            location: 'Huế · Cách bạn 300m',
            roomInfo:'1 phòng khách sạn: 1 giường đôi\nhoặc 2 giường đơn',
            price: 'US\$38',
          ),
          HotelCard(
            imageUrl: 'https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg',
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
            imageUrl: 'https://images.pexels.com/photos/262048/pexels-photo-262048.jpeg',
            name: 'Mật Ong HOUSE',
            rating: '10',
            ratingText: 'Xuất sắc · 2 đánh giá',
            location: 'Huế · Cách bạn 350m',
            roomInfo: '1 phòng riêng: 1 giường',
            price: 'US\$13',
            warning:
                'Chỉ còn 2 căn với giá này trên Booking.com\n✓ Không cần thanh toán trước',
          ),
          HotelCard(
            imageUrl: 'https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg', 
            name: 'Orin Hotel', 
            rating: '9.5', 
            ratingText: 'Tốt · 5 đánh giá', 
            location: 'Pakse  · cách bạn 600km', 
            roomInfo: '1 phòng riêng: 2 giường', 
            price: 'US\$20',
          ),
          HotelCard(
            imageUrl: 'https://images.pexels.com/photos/271618/pexels-photo-271618.jpeg', 
            name: 'Centrara Apartment', 
            rating: '8.5', 
            ratingText: 'Tốt · 7 đánh giá', 
            location: 'Đà nẵng · cách bạn 54km', 
            roomInfo: '1 phòng đơn', 
            price: 'US\$33'
          ),
          HotelCard(
            imageUrl: 'https://images.pexels.com/photos/189296/pexels-photo-189296.jpeg', 
            name: 'Parkson Hotel', 
            rating: '10', 
            ratingText: 'Xuất sắc · 25 đánh giá', 
            location: 'Huế · cách bạn 1.5km', 
            roomInfo: '1 phòng · 1 giường king size', 
            price: 'US\$42'
          ),
          HotelCard(
            imageUrl: 'https://images.pexels.com/photos/261102/pexels-photo-261102.jpeg', 
            name: 'Luiwy riverside', 
            rating: '9.5', 
            ratingText: 'Xuất sắc · 32 đánh giá', 
            location: 'Huế · cách bạn 680m', 
            roomInfo: '1 phòng · 2 giường đơn', 
            price: 'US\$55'
          ),
          HotelCard(
            imageUrl: 'https://images.pexels.com/photos/262048/pexels-photo-262048.jpeg', 
            name: 'MIEMIE Homestay', 
            rating: '9', 
            ratingText: 'Tốt · 21 đánh giá', 
            location: 'Đà nẵng · cách bạn 53km', 
            roomInfo: '1 phòng · 1 giường king', 
            price: 'US\$19'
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

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  Text(
                    location,
                    style: const TextStyle(fontSize: 12),
                  ),

                  const SizedBox(height: 4),
                  Text(
                    roomInfo,
                    style: const TextStyle(fontSize: 12),
                  ),

                  const SizedBox(height: 6),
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


class Baitap2 extends StatefulWidget {
  const Baitap2({super.key});

  @override
  State<Baitap2> createState() => _Baitap2State();
}

class _Baitap2State extends State<Baitap2> {

  List<Map<String, dynamic>> hotelList = [
    {
      "name": "ÊMM Hotel Hue",
      "imageUrl": "https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg",
      "score": 9.1,
      "reviewText": "Tuyệt hảo",
      "reviewCount": 677,
      "location": "Huế • Cách bạn 300m",
      "price": 38,
      "hasBreakfast": true,
      "isLimited": false
    },
    {
      "name": "LittleBloom homestay",
      "imageUrl": "https://images.pexels.com/photos/3754595/pexels-photo-3754595.jpeg",
      "score": 10.0,
      "reviewText": "Xuất sắc",
      "reviewCount": 4,
      "location": "Thôn Trường Giang • Cách bạn 300m",
      "price": 15,
      "hasBreakfast": false,
      "isLimited": true
    },
    {
      "name": "Amily homestay",
      "imageUrl": "https://images.pexels.com/photos/1571459/pexels-photo-1571459.jpeg",
      "score": 9.5,
      "reviewText": "Tốt",
      "reviewCount": 10,
      "location": "Vy Da, Hue",
      "price": 50,
      "hasBreakfast": true,
      "isLimited": true
    },
    {
      "name" : "Dennis Hotel",
      "imageUrl": "https://images.pexels.com/photos/271624/pexels-photo-271624.jpeg",
      "score": 9.5,
      "reviewText" : "Tốt",
      "reviewCount" : 16,
      "location" : "Pakse, Laos",
      "price" : 62,
      "hasBreakfast" : true,
      "isLimited": false
    },
    {
      "name" : "Semi Hotel",
      "imageUrl": "https://images.pexels.com/photos/189296/pexels-photo-189296.jpeg",
      "score": 8.5,
      "reviewText" : "Tốt",
      "reviewCount" : 34,
      "location" : "Paksong, Laos",
      "price" : 26,
      "hasBreakfast" : false,
      "isLimited": false
    },
    {
      "name" : "Momay Homestay",
      "imageUrl": "https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg",
      "score": 9.5,
      "reviewText" : "Tốt",
      "reviewCount" : 12,
      "location" : "Sekong, Laos",
      "price" : 19,
      "hasBreakfast" : false,
      "isLimited": true
    },
    {
      "name" : "Meakong riverside",
      "imageUrl": "https://images.pexels.com/photos/261102/pexels-photo-261102.jpeg",
      "score": 9,
      "reviewText" : "Tốt",
      "reviewCount" : 35,
      "location" : "Savanhnakhet, Laos",
      "price" : 59,
      "hasBreakfast" : true,
      "isLimited": true
    },
  ];

  List<Map<String, dynamic>> filteredHotels = [];

  @override
  void initState() {
    super.initState();
    filteredHotels = hotelList;
  }

  void searchHotel(String keyword) {
    setState(() {
      filteredHotels = hotelList.where((hotel) {
        return hotel["name"]
            .toLowerCase()
            .contains(keyword.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [

          ListView(
            padding: const EdgeInsets.only(top: 140),
            children: [
              _buildFilterBar(),
              const Divider(height: 1),

              ...filteredHotels.map((hotel) {
                return Column(
                  children: [
                    _buildHotelItem(
                      name: hotel["name"],
                      imageUrl: hotel["imageUrl"],
                      score: hotel["score"],
                      reviewText: hotel["reviewText"],
                      reviewCount: hotel["reviewCount"],
                      location: hotel["location"],
                      price: hotel["price"],
                      hasBreakfast: hotel["hasBreakfast"],
                      isLimited: hotel["isLimited"],
                    ),
                    const Divider()
                  ],
                );
              }).toList()
            ],
          ),

          Container(
            height: 100,
            color: const Color(0xFF003580),
            padding: const EdgeInsets.only(bottom: 35, left: 50, right: 50),
            child: const Row(
              children: [
                Text("07:30",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
                SizedBox(width: 8),
                Icon(Icons.notifications_active,
                    color: Colors.white, size: 16),
                Spacer(),
                Icon(Icons.signal_cellular_4_bar,
                    color: Colors.white, size: 16),
                SizedBox(width: 4),
                Icon(Icons.battery_full,
                    color: Colors.white, size: 16),
              ],
            ),
          ),

          Positioned(
            top: 65,
            left: 15,
            right: 15,
            child: Container(
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10)
                ],
              ),
              child: Row(
                children: [

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Icon(Icons.search),
                  ),

                  Expanded(
                    child: TextField(
                      onChanged: searchHotel,
                      decoration: const InputDecoration(
                        hintText: "Tìm khách sạn, homestay...",
                        border: InputBorder.none,
                      ),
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

  Widget _buildFilterBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(children: [
            Icon(Icons.swap_vert, size: 20),
            SizedBox(width: 4),
            Text("Sắp xếp")
          ]),
          Row(children: [
            Icon(Icons.tune, size: 20),
            SizedBox(width: 4),
            Text("Lọc")
          ]),
          Row(children: [
            Icon(Icons.map_outlined, size: 20),
            SizedBox(width: 4),
            Text("Bản đồ")
          ]),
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

          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  width: 125,
                  height: 160,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                      width: 125,
                      height: 160,
                      color: Colors.grey[200]),
                ),
              ),

              if (hasBreakfast)
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF008009),
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8)),
                    ),
                    child: const Text(
                      "Bao bữa sáng",
                      style: TextStyle(
                          color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15),
                      ),
                    ),
                    const Icon(Icons.favorite_border, size: 20),
                  ],
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF003580),
                        borderRadius:
                            BorderRadius.circular(4),
                      ),
                      child: Text(
                        "$score",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(reviewText,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13)),
                    Text(" · $reviewCount đánh giá",
                        style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12)),
                  ],
                ),

                const SizedBox(height: 4),

                Text(location,
                    style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black87)),

                const SizedBox(height: 25),

                Align(
                  alignment: Alignment.centerRight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        "1 phòng riêng: 1 giường",
                        style: TextStyle(fontSize: 12),
                      ),
                      Text(
                        "US\$$price",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20),
                      ),
                      const Text(
                        "Đã bao gồm thuế và phí",
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11),
                      ),
                      if (isLimited)
                        const Text(
                          "Chỉ còn 1 căn với giá này!",
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: 11),
                        ),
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




class BaiTap3 extends StatefulWidget {
  const BaiTap3({super.key});

  @override
  State<BaiTap3> createState() => _BaiTap3State();
}

class _BaiTap3State extends State<BaiTap3> {

  Map<String, Map<String, dynamic>> cart = {};

  final List<Map<String, dynamic>> products = [
    {
      "name": "Apple",
      "unit": "Kg",
      "price": 20,
      "imageUrl":
          "https://images.pexels.com/photos/102104/pexels-photo-102104.jpeg"
    },
    {
      "name": "Mango",
      "unit": "Doz",
      "price": 30,
      "imageUrl":
          "https://images.pexels.com/photos/2294471/pexels-photo-2294471.jpeg"
    },
    {
      "name": "Banana",
      "unit": "Doz",
      "price": 10,
      "imageUrl":
          "https://images.pexels.com/photos/461208/pexels-photo-461208.jpeg"
    },
    {
      "name": "Strawberry",
      "unit": "Kg",
      "price": 45,
      "imageUrl":
          "https://images.pexels.com/photos/89778/strawberries-frisch-ripe-sweet-89778.jpeg"
    },
    {
      "name": "Avocado",
      "unit": "Kg",
      "price": 59,
      "imageUrl":
          "https://images.pexels.com/photos/557659/pexels-photo-557659.jpeg"
    },
    {
      "name": "Orange",
      "unit": "Kg",
      "price": 19,
      "imageUrl":
          "https://images.pexels.com/photos/42059/citrus-diet-food-fresh-42059.jpeg"
    },
    {
      "name": "Kiwi",
      "unit": "Kg",
      "price": 29,
      "imageUrl":
          "https://images.pexels.com/photos/867349/pexels-photo-867349.jpeg"
    },
  ];

  void addToCart(Map<String, dynamic> product) {
    setState(() {
      if (cart.containsKey(product["name"])) {
        cart[product["name"]]!["qty"]++;
      } else {
        cart[product["name"]] = {...product, "qty": 1};
      }
    });
  }

  void openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartPage(
          cart: cart,
          updateCart: () => setState(() {}),
        ),
      ),
    );
  }

  int totalItems() {
    int total = 0;
    for (var item in cart.values) {
      total += item["qty"] as int;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Product List",
            style: TextStyle(color: Colors.white)),
        actions: [

          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart,
                    color: Colors.white),
                onPressed: openCart,
              ),

              if (totalItems() > 0)
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle),
                    child: Text(
                      totalItems().toString(),
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12),
                    ),
                  ),
                )
            ],
          )
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        itemBuilder: (context, index) {

          final product = products[index];

          return ProductItem(
            name: product["name"],
            unit: product["unit"],
            price: product["price"],
            imageUrl: product["imageUrl"],
            onAdd: () => addToCart(product),
          );
        },
      ),
    );
  }
}

class ProductItem extends StatelessWidget {

  final String name;
  final String unit;
  final int price;
  final String imageUrl;
  final VoidCallback onAdd;

  const ProductItem({
    super.key,
    required this.name,
    required this.unit,
    required this.price,
    required this.imageUrl,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      color: const Color.fromARGB(255, 246, 225, 232),
      margin: const EdgeInsets.only(bottom: 10),

      child: Padding(
        padding: const EdgeInsets.all(12),

        child: Row(
          children: [

            Image.network(
              imageUrl,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text("Name: $name",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                  Text("Unit: $unit"),
                  Text("Price: \$$price",
                      style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            ElevatedButton(
              onPressed: onAdd,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white),
              child: const Text("Add to Cart"),
            )
          ],
        ),
      ),
    );
  }
}

class CartPage extends StatefulWidget {

  final Map<String, Map<String, dynamic>> cart;
  final VoidCallback updateCart;

  const CartPage(
      {super.key, required this.cart, required this.updateCart});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  void increase(String name) {
    setState(() {
      widget.cart[name]!["qty"]++;
    });
    widget.updateCart();
  }

  void decrease(String name) {
    setState(() {
      if (widget.cart[name]!["qty"] > 1) {
        widget.cart[name]!["qty"]--;
      }
    });
    widget.updateCart();
  }

  void remove(String name) {
    setState(() {
      widget.cart.remove(name);
    });
    widget.updateCart();
  }

  int totalPrice() {
    int total = 0;
    for (var item in widget.cart.values) {
      total += (item["price"] as int) * (item["qty"] as int);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart"),
      ),

      body: widget.cart.isEmpty
          ? const Center(child: Text("Cart is empty"))
          : Column(
              children: [

                Expanded(
                  child: ListView(
                    children: widget.cart.values.map((item) {

                      return ListTile(
                        leading: Image.network(
                          item["imageUrl"],
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),

                        title: Text(item["name"]),
                        subtitle:
                            Text("\$${item["price"]}"),

                        trailing: Row(
                          mainAxisSize:
                              MainAxisSize.min,
                          children: [

                            IconButton(
                              icon: const Icon(
                                  Icons.remove),
                              onPressed: () =>
                                  decrease(item["name"]),
                            ),

                            Text(item["qty"].toString()),

                            IconButton(
                              icon:
                                  const Icon(Icons.add),
                              onPressed: () =>
                                  increase(item["name"]),
                            ),

                            IconButton(
                              icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red),
                              onPressed: () =>
                                  remove(item["name"]),
                            )
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    "Total: \$${totalPrice()}",
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
    );
  }
}

class BaiTap4 extends StatelessWidget {
  const BaiTap4({super.key});

  @override
  Widget build(BuildContext context) {
    Widget titleSection = Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Tad Kwang Si Waterfall',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  'Luang Phrabang, Laos',
                  style: TextStyle(color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          Icon(Icons.star, color: Colors.red[500]),
          const Text('41'),
        ],
      ),
    );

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

    Color color = Theme.of(context).primaryColor; 
    
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );

    Widget textSection = Padding(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'The Kuang Si Falls or Kuang Xi Falls alternatively known '
        'as the Tat Kuang Si Waterfalls, is a multi-tiered waterfall about '
        '29 kilometers (18 mi) south of Luang Prabang.The journey takes 53 '
        'minutes from Luang Prabang Night Market downtown.'
        'The waterfalls are a favorite side trip for tourists in '
        'Luang Prabang, and begin in shallow pools atop a steep hillside.'
        'These lead to the main fall with a drop of 60 meters (200 ft).',
        softWrap: true,
      ),
    );

    return Scaffold(
      body: ListView(
        children: [
          Image.network(
            'https://images.pexels.com/photos/31504653/pexels-photo-31504653.jpeg',
            width: 600,
            height: 240,
            fit: BoxFit.cover,
          ),
          
          titleSection,  
          buttonSection, 
          textSection,   
        ],
      ),
    );
  }
}


class BaiTap5 extends StatelessWidget {
  const BaiTap5 ({super.key});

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
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        height: 160, 
        decoration: BoxDecoration(
          color: mauNen, 
          borderRadius: BorderRadius.circular(20), 
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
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
                  maxLines: 2, 
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  maLop,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const Spacer(), 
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
            Positioned(
              right: -10,
              bottom: -10,
              child: Icon(
                iconTrangTri,
                size: 80,
                color: Colors.white.withOpacity(0.2), 
              ),
            ),
            const Positioned(
              top: 0,
              right: 0,
              child: Icon(Icons.more_horiz, color: Colors.white),
            )
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white, 
      appBar: AppBar(
        title: const Text("Các khóa học của tôi", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0, 
      ),
      body: ListView(
        padding: const EdgeInsets.all(16), 
        children: [
          blockLopHoc(
            tenMon: "XML và ứng dụng",
            maLop: "2025-2026.1.TIN4583.001",
            soHocVien: "58 học viên",
            mauNen: const Color(0xFF455A64), 
            iconTrangTri: Icons.verified,
          ),

          blockLopHoc(
            tenMon: "Lập trình ứng dụng cho các thiết bị di động",
            maLop: "2025-2026.1.TIN4403.006",
            soHocVien: "55 học viên",
            mauNen: const Color(0xFFD86445), 
            iconTrangTri: Icons.book,
          ),
          blockLopHoc(
            tenMon: "Lập trình ứng dụng cho các thiết bị di động",
            maLop: "2025-2026.1.TIN4403.005",
            soHocVien: "52 học viên",
            mauNen: const Color(0xFF455A64), 
            iconTrangTri: Icons.table_bar,
          ),

          blockLopHoc(
            tenMon: "Lập trình ứng dụng cho các thiết bị di động",
            maLop: "2025-2026.1.TIN4403.004",
            soHocVien: "50 học viên",
            mauNen: const Color(0xFF2864C6), 
            iconTrangTri: Icons.school,
          ),
          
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

class BaiTap6 extends StatefulWidget {
  const BaiTap6({super.key});

  @override
  State<BaiTap6> createState() => _BaiTap6State();
}

class _BaiTap6State extends State<BaiTap6> {

  int currentIndex = 0;

  final List<Map<String, String>> emails = [
    {
      "name": "ant.wilson",
      "title": "Your Supabase Project nguyendung622's Pr...",
      "content": "Hi there, To optimize cloud resources...",
      "time": "06:34"
    },
    {
      "name": "Google Play",
      "title": "dBlog Studio: Supporting you...",
      "content": "Supporting you for the upcoming...",
      "time": "05:10"
    },
    {
      "name": "EAI GOODTECHS 2026",
      "title": "EAI GOODTECHS notification...",
      "content": "Dear Dung Nguyen, We are pleased...",
      "time": "04:17"
    },
    {
      "name": "Atlassian",
      "title": "Tell us about your Atlassian experience!",
      "content": "Take our short survey...",
      "time": "03:08"
    },
    {
      "name": "OpenAI",
      "title": "New speech models now available",
      "content": "Introducing gpt-realtime...",
      "time": "01:32"
    },
    {
      "name": "Samsung Electronics Vietnam",
      "title": "[QC] AI phone vượt xa những gì...",
      "content": "Tự mình kiểm chứng...",
      "time": "9 thg 3"
    }
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.grey[300],
        elevation: 0,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              SizedBox(width: 1),
              Icon(Icons.menu),
              SizedBox(width: 10),
              Text("Tìm trong thư"),
              Spacer(),
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/100"),
              ),
              SizedBox(width: 20)
            ],
          ),
        ),
      ),

      body: ListView.builder(
        itemCount: emails.length,
        itemBuilder: (context, index) {

          final email = emails[index];

          return ListTile(

            leading: CircleAvatar(
              backgroundColor: const Color.fromARGB(255, 38, 113, 174),
              child: Text(
                email["name"]![0],
                style: const TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),

            title: Text(
              email["name"]!,
              style: const TextStyle(
                  fontWeight: FontWeight.bold),
            ),

            subtitle: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  email["title"]!,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold),
                ),
                Text(email["content"]!)
              ],
            ),

            trailing: Column(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text(email["time"]!),
                const Icon(Icons.star_border)
              ],
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color.fromARGB(255, 194, 220, 241),
        icon: const Icon(Icons.edit),
        label: const Text("Soạn thư"),
      ),

      bottomNavigationBar: SizedBox(
        height: 70,
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
      });
    },

        items: const [

          BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.only(top: 11),
              child: Icon(Icons.mail),
            ),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.only(top: 11),
              child: Icon(Icons.chat_bubble_outline),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.only(top: 11),
              child: Icon(Icons.videocam_outlined),
            ),
            label: "",
          ),
        ],
      ),
      )
    );
  }
}


class BaiTap7 extends StatefulWidget {
  const BaiTap7({super.key});

  @override
  State<BaiTap7> createState() => _BaiTap7State();
}

class _BaiTap7State extends State<BaiTap7> {

  int currentIndex = 0;

  final List<Map<String, String>> chats = [

    {
      "name": "Nhà Hàng SALA",
      "message": "Dạ mình check zalo giúp e nhé",
      "time": "Tue",
      "avatar": "https://images.pexels.com/photos/13363623/pexels-photo-13363623.jpeg"
    },
    {
      "name": "Maison De Charme",
      "message": "Chào Amily! Chúng tôi có thể giúp gì cho bạn?",
      "time": "Mar 15",
      "avatar": "https://images.pexels.com/photos/19367315/pexels-photo-19367315.jpeg"
    },

    {
      "name": "Stella - nhà hàng trên sông",
      "message": "Stella sent the ad...",
      "time": "Mar 13",
      "avatar": "https://images.pexels.com/photos/26976251/pexels-photo-26976251.jpeg"
    },

    {
      "name": "Sky View Restaurant",
      "message": "Chào Amily! Chúng tôi có thể giúp gì cho bạn?",
      "time": "Mar 13",
      "avatar": "https://images.pexels.com/photos/11397441/pexels-photo-11397441.jpeg"
    },

    {
      "name": "Herbal Pizza & Steak",
      "message": "Herbal Pizza sent the message",
      "time": "Mar 12",
      "avatar": "https://images.unsplash.com/photo-1555396273-367ea4eb4db5"
    },

    {
      "name": "TouK Ta",
      "message": "Reacted ❤️ to your message",
      "time": "Mar 10",
      "avatar": "https://images.pexels.com/photos/1754895/pexels-photo-1754895.jpeg"
    },

    {
      "name": "Cherry linlada",
      "message": "Reacted ❤️ to your message",
      "time": "Mar 9",
      "avatar": "https://images.pexels.com/photos/1870320/pexels-photo-1870320.jpeg"
    },

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,

        title: const Text(
          "messenger",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ),

        actions: const [

          Icon(Icons.edit, color: Color.fromARGB(255, 0, 0, 0)),

          SizedBox(width: 15),

          Icon(Icons.facebook, color: Color.fromARGB(255, 0, 0, 0)),

          SizedBox(width: 15)

        ],
      ),

      body: ListView.builder(

        itemCount: chats.length,

        itemBuilder: (context, index) {

          final chat = chats[index];

          return ListTile(

            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(chat["avatar"]!),
            ),

            title: Text(
              chat["name"]!,
              style: const TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontWeight: FontWeight.bold),
            ),

            subtitle: Text(
              chat["message"]!,
              style: const TextStyle(
                color: Color.fromARGB(149, 0, 0, 0),
              ),
              overflow: TextOverflow.ellipsis,
            ),

            trailing: Text(
              chat["time"]!,
              style: const TextStyle(
                color: Color.fromARGB(255, 0, 0, 0),
              ),
            ),
          );
        },
      ),

      floatingActionButton: Container(
        width: 60,
        height: 60,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
            Colors.blue,
            Colors.purple,
            Colors.cyan
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Icon(
        Icons.auto_awesome,
        color: Colors.white,
        size: 28,
      ),
    ),

      bottomNavigationBar: BottomNavigationBar(

        backgroundColor: Colors.black,

        selectedItemColor: Colors.blue,

        unselectedItemColor: Colors.grey,

        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble),
            label: "Chats",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_outline),
            label: "Stories",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Notifications",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: "Menu",
          ),

        ],
      ),
    );
  }
}


class BaiTap8 extends StatefulWidget {
  const BaiTap8({super.key});

  @override
  State<BaiTap8> createState() => _BaiTap8State();
}

class _BaiTap8State extends State<BaiTap8> {

  double progress = 0.08;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      body: SafeArea(
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 23,
                vertical: 15),
              child: Row(
                children: const [

                  Icon(Icons.keyboard_arrow_down,
                      color: Colors.white),

                  Spacer(),

                  Icon(Icons.cast, color: Colors.white),

                  SizedBox(width: 15),

                  Icon(Icons.more_vert, color: Colors.white)

                ],
              ),
            ),

            const SizedBox(height: 10),

            Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey[700],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "Song",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Video",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )

                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  "https://images.pexels.com/photos/3756766/pexels-photo-3756766.jpeg",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),


            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                "Morning Cover by Mia Kirkland",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                "Mia Kirkland",
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15),
              ),
            ),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 29),
              child: Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Row(
                    children: const [

                      Icon(Icons.thumb_up,
                          color: Colors.white),

                      SizedBox(width: 5),

                      Text("4.1K",
                          style:
                              TextStyle(color: Colors.white)),

                      SizedBox(width: 20),

                      Icon(Icons.thumb_down,
                          color: Colors.white),

                      SizedBox(width: 20),

                      Icon(Icons.comment,
                          color: Colors.white),

                      SizedBox(width: 5),

                      Text("262",
                          style:
                              TextStyle(color: Colors.white)),

                    ],
                  ),

                  Row(
                    children: const [

                      Icon(Icons.playlist_add,
                          color: Colors.white),

                      SizedBox(width: 5),

                      Text("Save",
                          style:
                              TextStyle(color: Colors.white))

                    ],
                  )

                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Slider(
                value: progress,
                onChanged: (value) {
                  setState(() {
                    progress = value;
                  });
                },
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [

                  Text("0:00",
                      style: TextStyle(color: Colors.grey)),

                  Spacer(),

                  Text("2:41",
                      style: TextStyle(color: Colors.grey)),

                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(

              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,

              children: const [

                Icon(Icons.shuffle,
                    color: Colors.white, size: 28),

                Icon(Icons.skip_previous,
                    color: Colors.white, size: 35),

                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.pause,
                      color: Colors.black, size: 35),
                ),

                Icon(Icons.skip_next,
                    color: Colors.white, size: 35),

                Icon(Icons.repeat,
                    color: Colors.white, size: 28),

              ],
            ),

            const Spacer(),

            const Padding(
              padding: EdgeInsets.only(bottom: 30),
              child: Row(

                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,

                children: [

                  Text("UP NEXT",
                      style:
                          TextStyle(color: Colors.grey)),

                  Text("LYRICS",
                      style:
                          TextStyle(color: Colors.grey)),

                  Text("RELATED",
                      style:
                          TextStyle(color: Colors.grey)),

                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}