import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class ViewBillsScreen extends StatefulWidget {
  const ViewBillsScreen({super.key});

  @override
  State<ViewBillsScreen> createState() => _ViewBillsScreenState();
}

class _ViewBillsScreenState extends State<ViewBillsScreen> {
  List<Map<String, dynamic>> _bills = [];

  @override
  void initState() {
    super.initState();
    _loadBills();
  }

  Future<void> _loadBills() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'billing.db'); // ✅ Same name as DBHelper

    final db = await openDatabase(path);
    final data = await db.query('bills', orderBy: 'id DESC');

    setState(() {
      _bills = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Bills')),
      body: _bills.isEmpty
          ? const Center(child: Text('No bills saved yet.'))
          : ListView.builder(
        itemCount: _bills.length,
        itemBuilder: (context, index) {
          final bill = _bills[index];
          return ListTile(
            title: Text(bill['name'] ?? 'Unknown'),
            subtitle: Text('Total: ₹${bill['total'] ?? 0}'),
          );
        },
      ),
    );
  }
}
