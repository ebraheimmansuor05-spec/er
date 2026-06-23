import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/widget/costem-botn.dart';
import 'package:flutter_application_1/core/function/navigation.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Map<String, dynamic>> cartProducts = [
    {
      'name': 'Red Dress',
      'price': 80,
      'quantity': 1,
      'image': 'assets/imdges/dress.png',
    },
    {
      'name': 'Blue Shirt',
      'price': 60,
      'quantity': 2,
      'image': 'assets/imdges/gggg.png',
    },
  ];

  int get totalPrice {
    int total = 0;
    for (var product in cartProducts) {
      total += (product['price'] as int) * (product['quantity'] as int);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 228, 217, 217),
      appBar: AppBar(title: const Text('Cart'), backgroundColor: Colors.teal),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartProducts.length,
                itemBuilder: (context, index) {
                  final product = cartProducts[index];
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Image.asset(product['image'], width: 80, height: 80),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product['name'],
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '\$${product['price']} x ${product['quantity']}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                cartProducts.removeAt(index);
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Total: \$$totalPrice',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            CostemBotn(
              text: 'Checkout',
              color: Colors.teal,
              onPressed: () {
                castomnaveget(context, '/Checkout');
              },
            ),
          ],
        ),
      ),
    );
  }
}
