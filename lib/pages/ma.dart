import 'package:flutter/material.dart';

class ji extends StatelessWidget {
  const ji({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "Product List",
          style: TextStyle(color: Colors.white),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.shopping_cart, color: Colors.white),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: const [
          ProductItem(
            name: "Apple",
            unit: "Kg",
            price: 20,
            imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/1/15/Red_Apple.jpg/265px-Red_Apple.jpg",
          ),
          ProductItem(
            name: "Mango",
            unit: "Doz",
            price: 30,
            imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/4/40/Mango_4.jpg/220px-Mango_4.jpg",
          ),
          ProductItem(
            name: "Banana",
            unit: "Doz",
            price: 10,
            imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/8/8a/Banana-Single.jpg/272px-Banana-Single.jpg",
          ),
          ProductItem(
            name: "Strawberry",
            unit: "Kg",
            price: 45,
            imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/2/29/PerfectStrawberry.jpg/220px-PerfectStrawberry.jpg",
          ),
        ],
      ),
    );
  }
}

class ProductItem extends StatelessWidget {
  final String name;
  final String unit;
  final int price;
  final String imageUrl; 

  const ProductItem({
    super.key,
    required this.name,
    required this.unit,
    required this.price,
    required this.imageUrl,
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
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.error);
              },
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Name: $name", 
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                  ),
                  Text("Unit: $unit"),
                  Text(
                    "Price: \$$price",
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black, 
                foregroundColor: Colors.white,
              ),
              child: const Text("Add to Cart"),
            )
          ],
        ),
      ),
    );
  }
}
