import 'package:flutter/material.dart';

class Myproduct extends StatelessWidget {
  const Myproduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Product List",style: TextStyle(color: Colors.white),),
        actions:const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.shopping_cart),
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
            imageUrl:"https://png.pngtree.com/png-clipart/20231018/original/pngtree-fresh-apple-fruit-red-png-image_13344485.png",
          ),
          ProductItem(
            name: "Mango",
            unit: "oz",
            price: 30,
            imageUrl: "https://www.pngmart.com/files/8/Mango-PNG-Image-Free-Download.png",
          ),
          ProductItem( 
            name: "Banana",
            unit: "oz",
            price: 10,
            imageUrl: "https://purepng.com/public/uploads/large/purepng.com-bananafruitsyellowfruit-981524754330lspp8.png",
          ),
          ProductItem(
            name: "Strawberry",
            unit: "oz", 
            price: 45, 
            imageUrl: "https://www.pngmart.com/files/3/Strawberry-PNG-Picture.png",
            ),
        ],
      ),
    );
  }
}
class ProductItem extends StatelessWidget{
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
        padding:const EdgeInsets.all(12),
        child: Row(
          children: [
            Image.network(
              imageUrl,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("name: $name"),
                  Text("unit: $unit"),
                  Text("price: \$$price"),
                ],
              ), 
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Add to Cart"),
            )
          ],
        ),
        ),
    );
  }
}