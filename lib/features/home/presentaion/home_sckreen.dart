import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/function/navigation.dart';
import 'package:flutter_application_1/core/utils/appassets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Map<String, dynamic>> products = [
    {
      "Icon": Icon(Icons.favorite, color: Colors.teal, size: 50),

      'name': 'Red Dress',
      'price': 80,
      'image': Assets.imdgesMmmmy,
      'count': 1,
    },

    {
      "Icon": Icon(Icons.favorite, color: Colors.teal, size: 50),

      'name': 'Blue Shirt',
      'price': 60,
      'image': Assets.imdgesWoom,
      'count': 1,
    },
    {
      "Icon": Icon(Icons.favorite, color: Colors.teal, size: 50),
      'name': 'Jeans',
      'price': 100,
      'image': Assets.imdgesMmmmy,
      'count': 1,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favourite')),
      backgroundColor: const Color.fromARGB(255, 228, 217, 217),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });

          if (index == 0) {
            castomnaveget(context, '/Home');
          } else if (index == 3) {
            castomnaveget(context, '/Cart');
          } else if (index == 4) {
            castomnaveget(context, '/Profile');
          }
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),
          NavigationDestination(icon: Icon(Icons.favorite), label: "Favorites"),
          NavigationDestination(icon: Icon(Icons.settings), label: "Settings"),
          NavigationDestination(icon: Icon(Icons.shopping_cart), label: "Cart"),

          NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      product['image'],
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(Icons.favorite, color: Colors.teal, size: 40),
                          ],
                        ),
                        Text(
                          product['name'],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '\$${product['price']}',
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(width: 130, height: 30),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  if (product['count'] > 0) {
                                    product['count']--;
                                  }
                                });
                              },
                              icon: Container(
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.rectangle,
                                ),
                                child: Icon(Icons.remove, color: Colors.white),
                              ),
                            ),

                            const SizedBox(width: 8),

                            Text(
                              product['count'].toString(),
                              style: const TextStyle(fontSize: 18),
                            ),

                            const SizedBox(width: 8),

                            IconButton(
                              onPressed: () {
                                setState(() {
                                  product['count']++;
                                });
                              },
                              icon: Container(
                                decoration: BoxDecoration(
                                  color: Colors.teal,
                                  shape: BoxShape.rectangle,
                                ),
                                child: Icon(Icons.add, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
