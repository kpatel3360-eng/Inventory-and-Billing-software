import 'package:flutter/material.dart';
import 'db_helper.dart';

class BillingScreen extends StatefulWidget {
  final List<Map<String, dynamic>> items;
  final double totalAmount;

  const BillingScreen({super.key, required this.items, required this.totalAmount});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  final TextEditingController _nameController = TextEditingController();
  final DBHelper dbHelper = DBHelper();

  Future<void> _saveBill() async {
    String name = _nameController.text.trim();
    double total = widget.totalAmount;

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter customer name')),
      );
      return;
    }

    await dbHelper.insertBill({'name': name, 'total': total});
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Bill saved for $name — ₹$total')),
    );
    _nameController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Billing')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Customer Billing Details',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: widget.items.length,
                itemBuilder: (context, index) {
                  final item = widget.items[index];
                  return ListTile(
                    title: Text(item['name']),
                    subtitle: Text('Qty: ${item['quantity']}'),
                  );
                },
              ),
            ),
            Text('Total Amount: ₹${widget.totalAmount.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                  border: OutlineInputBorder(), labelText: 'Enter Customer Name'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _saveBill,
              child: const Text('Save Bill'),
            )
          ],
        ),
      ),
    );
  }
}
