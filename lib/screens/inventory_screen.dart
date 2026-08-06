import 'package:flutter/material.dart';
import 'billing_screen.dart';
import 'view_bills_screen.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  List<Map<String, dynamic>> items = [
    {'name': 'Nike Jordan 6', 'quantity': 10, 'price': 15000.0},
    {'name': 'New Balance 2002r', 'quantity': 15, 'price': 20000.0},
    {'name': 'Asics Gel', 'quantity': 20, 'price': 14000.0},
    {'name': 'Adidas Samba (Green)', 'quantity': 10, 'price': 15000.0},
    {'name': 'New Balance 2002r (Ginger Lemon Limited Edition)', 'quantity': 10, 'price': 25000.0},
    {'name': 'Onitsuka Tiger (Golden Fleece)', 'quantity': 10, 'price': 15000.0},
  ];

  List<Map<String, dynamic>> cart = [];

  int get totalCartItems =>
      cart.fold(0, (sum, item) => sum + (item['quantity'] as int));

  double get totalAmount => cart.fold(0, (sum, item) {
    double price = items.firstWhere((i) => i['name'] == item['name'])['price'];
    return sum + (item['quantity'] as int) * price;
  });

  void addToCart(int index) {
    if ((items[index]['quantity'] as int) > 0) {
      setState(() {
        items[index]['quantity']--;
        int existing = cart.indexWhere((e) => e['name'] == items[index]['name']);
        if (existing != -1) {
          cart[existing]['quantity']++;
        } else {
          cart.add({'name': items[index]['name'], 'quantity': 1});
        }
      });
    }
  }

  void removeFromCart(int index) {
    int existing = cart.indexWhere((e) => e['name'] == items[index]['name']);
    if (existing != -1 && (cart[existing]['quantity'] as int) > 0) {
      setState(() {
        cart[existing]['quantity']--;
        items[index]['quantity']++;
        if ((cart[existing]['quantity'] as int) == 0) {
          cart.removeAt(existing);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory'),
        backgroundColor: Colors.yellow,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text('Cart: $totalCartItems'),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.receipt_long),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BillingScreen(
                    items: cart,
                    totalAmount: totalAmount,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: Text(items[index]['name']),
            subtitle: Text('Available: ${items[index]['quantity']}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                    onPressed: () => removeFromCart(index),
                    icon: const Icon(Icons.remove_circle_outline, color: Colors.red)),
                IconButton(
                    onPressed: () => addToCart(index),
                    icon: const Icon(Icons.add_circle_outline, color: Colors.green)),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ViewBillsScreen()),
          );
        },
        child: const Icon(Icons.storage),
      ),
    );
  }
}
