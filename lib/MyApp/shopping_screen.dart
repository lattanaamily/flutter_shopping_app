import 'package:flutter/material.dart';
import 'api_service.dart';


class ShoppingScreen extends StatefulWidget {
  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<dynamic>> _productsFuture;
  final Map<int, dynamic> _cart = {};
  static List<Map<String, dynamic>> _orderHistory = [];

  @override
  void initState() {
    super.initState();
    _productsFuture = _apiService.getProducts();
  }

  void _addToCart(dynamic product) {
    setState(() {
      int id = product['id'];
      if (_cart.containsKey(id)) {
        _cart[id]['quantity'] += 1;
      } else {
        _cart[id] = {...product, 'quantity': 1};
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Đã thêm ${product['title']} vào giỏ"),
        duration: const Duration(milliseconds: 500),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  double _calculateTotal() {
    double total = 0;
    _cart.forEach((id, item) {
      total += (item['price'] * item['quantity']);
    });
    return total;
  }

  PreferredSizeWidget _buildHeader(BuildContext context, String title, {List<Widget>? actions, bool isRoot = false}) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(100), 
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(23, 15, 23, 5), 
          child: Container(
            height: 65, 
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 223, 159, 238),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(255, 165, 100, 175).withOpacity(0.3),
                  spreadRadius: 1, blurRadius: 10, offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
  onPressed: () {
    Navigator.pop(context);},
                    ),
                

                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: isRoot ? 0 : 5),
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900, 
                        letterSpacing: 1.5, 
                        fontSize: 18, 
                        color: Colors.white
                      ),
                    ),
                  ),
                ),

                if (actions != null) ...actions,
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5FF),
      appBar: _buildHeader(
        context, 
        "SHOPPING", 
        isRoot: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => OrderHistoryScreen(history: _orderHistory))),
          ),
          _buildCartBadge(),
        ]
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFFD18CE0)));
          }
          if (snapshot.hasError) return Center(child: Text("Lỗi: ${snapshot.error}"));
          final products = snapshot.data ?? [];
          
          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 20), 
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) => _buildProductCard(products[index]),
          );
        },
      ),
    );
  }

  Widget _buildCartBadge() {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 26),
          onPressed: () => _showCartBottomSheet(context),
        ),
        if (_cart.isNotEmpty)
          Positioned(
            right: 5, top: 12,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: Text(
                '${_cart.values.fold(0, (sum, item) => sum + (item['quantity'] as int))}', 
                style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold), 
                textAlign: TextAlign.center
              ),
            ),
          )
      ],
    );
  }

  Widget _buildProductCard(dynamic item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.network(item['thumbnail'] ?? '', width: double.infinity, fit: BoxFit.cover, 
                errorBuilder: (c, e, s) => const Icon(Icons.image_not_supported)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['title'] ?? '', maxLines: 1, overflow: TextOverflow.ellipsis, 
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("\$${item['price']}", style: const TextStyle(color: Color(0xFFD18CE0), fontWeight: FontWeight.w900, fontSize: 16)),
                    InkWell(
                      onTap: () => _addToCart(item),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(color: Color(0xFFFDF5FF), shape: BoxShape.circle),
                        child: const Icon(Icons.add_shopping_cart, size: 18, color: Color(0xFFD18CE0)),
                      ),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  void _showCartBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: const EdgeInsets.all(25),
              height: MediaQuery.of(context).size.height * 0.7,
              child: Column(
                children: [
                  const Text("GIỎ HÀNG CỦA BẠN", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFFD18CE0))),
                  const Divider(),
                  if (_cart.isEmpty) 
                    const Expanded(child: Center(child: Text("Giỏ hàng đang trống!")))
                  else
                    Expanded(
                      child: ListView(
                        children: _cart.values.map((item) {
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(item['thumbnail'], width: 50, height: 50, fit: BoxFit.cover),
                            ),
                            title: Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            subtitle: Text("\$${item['price']}", style: const TextStyle(color: Color(0xFFD18CE0))),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove_circle_outline, color: Colors.grey),
                                  onPressed: () {
                                    setState(() {
                                      if (item['quantity'] > 1) item['quantity']--;
                                      else _cart.remove(item['id']);
                                    });
                                    setModalState(() {});
                                  },
                                ),
                                Text('${item['quantity']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(
                                  icon: const Icon(Icons.add_circle_outline, color: Color(0xFFD18CE0)),
                                  onPressed: () {
                                    setState(() { item['quantity']++; });
                                    setModalState(() {});
                                  },
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Tổng cộng:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Text("\$${_calculateTotal().toStringAsFixed(2)}", 
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFFD18CE0))),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD18CE0),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                    ),
                    onPressed: _cart.isEmpty ? null : () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) => CheckoutScreen(
                          totalPrice: _calculateTotal(),
                          cartItems: _cart,
                          onOrderComplete: (newOrder) {
                            setState(() {
                              _orderHistory.insert(0, newOrder);
                              _cart.clear();
                            });
                          },
                        )
                      ));
                    },
                    child: const Text("THANH TOÁN NGAY", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            );
          }
        );
      },
    );
  }
}

class CheckoutScreen extends StatefulWidget {
  final double totalPrice;
  final Map<int, dynamic> cartItems;
  final Function(Map<String, dynamic>) onOrderComplete;

  const CheckoutScreen({required this.totalPrice, required this.cartItems, required this.onOrderComplete});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController addressController = TextEditingController();
  String _paymentMethod = 'Tiền mặt';

  @override
  Widget build(BuildContext context) {
    final shoppingState = context.findAncestorStateOfType<_ShoppingScreenState>();
    
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5FF),
      appBar: shoppingState?._buildHeader(context, "CHECKOUT") ?? AppBar(title: const Text("CHECKOUT")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [BoxShadow(color: Colors.purple.withOpacity(0.1), blurRadius: 20)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("ĐỊA CHỈ GIAO HÀNG", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 10),
              TextField(
                controller: addressController,
                decoration: InputDecoration(
                  hintText: "Số nhà, tên đường...",
                  filled: true,
                  fillColor: const Color(0xFFFDF5FF),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 30),
              const Text("HÌNH THỨC THANH TOÁN", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              RadioListTile(
                title: const Text("Tiền mặt (COD)"),
                value: 'Tiền mặt',
                groupValue: _paymentMethod,
                activeColor: const Color(0xFFD18CE0),
                onChanged: (val) => setState(() => _paymentMethod = val.toString()),
              ),
              RadioListTile(
                title: const Text("Ví điện tử / Banking"),
                value: 'Banking',
                groupValue: _paymentMethod,
                activeColor: const Color(0xFFD18CE0),
                onChanged: (val) => setState(() => _paymentMethod = val.toString()),
              ),
              const Divider(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Tổng thanh toán:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("\$${widget.totalPrice.toStringAsFixed(2)}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFFD18CE0))),
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if(addressController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Vui lòng nhập địa chỉ!")));
                      return;
                    }
                    final order = {
                      'id': 'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                      'date': '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                      'total': widget.totalPrice,
                      'method': _paymentMethod,
                    };
                    widget.onOrderComplete(order);
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderSuccessScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD18CE0),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text("HOÀN TẤT ĐẶT HÀNG", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderSuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5FF),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_rounded, size: 100, color: Color(0xFFD18CE0)),
            const SizedBox(height: 20),
            const Text("ĐẶT HÀNG THÀNH CÔNG", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFFD18CE0))),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pop(context), 
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD18CE0)),
              child: const Text("TIẾP TỤC MUA SẮM", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

class OrderHistoryScreen extends StatelessWidget {
  final List<Map<String, dynamic>> history;
  OrderHistoryScreen({required this.history});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5FF),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(23, 15, 23, 5),
            child: Container(
              height: 65,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 223, 159, 238),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 165, 100, 175).withOpacity(0.3),
                    spreadRadius: 1, blurRadius: 10, offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 5),
                      child: Text(
                        "HISTORY",
                        style: TextStyle(
                          fontWeight: FontWeight.w900, 
                          letterSpacing: 1.5, 
                          fontSize: 18, 
                          color: Colors.white
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: history.isEmpty 
        ? const Center(child: Text("Bạn chưa có đơn hàng nào!"))
        : ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: history.length,
            itemBuilder: (context, index) {
              final item = history[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white, 
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.shopping_bag, color: Color(0xFFD18CE0), size: 30),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Mã: ${item['id']}", style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text("Ngày: ${item['date']}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Text("\$${item['total'].toStringAsFixed(2)}", style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFFD18CE0))),
                  ],
                ),
              );
            },
          ),
    );
  }
}