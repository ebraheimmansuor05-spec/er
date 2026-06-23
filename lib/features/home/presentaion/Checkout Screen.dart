import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/widget/costem-botn.dart';
import 'package:flutter_application_1/core/function/navigation.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartItems = [
      {'name': 'Red Dress', 'price': 80},
      {'name': 'Blue Shirt', 'price': 60},
      {'name': 'Jeans', 'price': 100},
    ];

    int total = cartItems.fold(0, (sum, item) => sum + (item['price'] as int));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.teal,
      ),
      backgroundColor: const Color.fromARGB(255, 228, 217, 217),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Order Summary',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  return ListTile(
                    title: Text(
                      item['name'] as String,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Text(
                      '\$${item['price']}',
                      style: const TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Total: \$$total',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            CostemBotn(
              text: 'Confirm Payment',
              color: Colors.teal,
              onPressed: () {
                castomnaveget(context, '/Home');
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
