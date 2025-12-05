
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/order.dart';
import '../repositories/order_repository.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  late Future<List<Order>> _ordersFuture;

  @override
  void initState() {
    super.initState();
    _refreshOrders();
  }

  void _refreshOrders() {
    setState(() {
      _ordersFuture = context.read<OrderRepository>().getOrders();
    });
  }

  Future<void> _showAddOrderDialog() async {
    final formKey = GlobalKey<FormState>();
    final medicationController = TextEditingController();
    final supplierController = TextEditingController();
    String status = 'Pending'; // Default status

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Order'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: medicationController,
                  decoration: const InputDecoration(labelText: 'Medication'),
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a medication' : null,
                ),
                TextFormField(
                  controller: supplierController,
                  decoration: const InputDecoration(labelText: 'Supplier'),
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a supplier' : null,
                ),
                DropdownButtonFormField<String>(
                  value: status,
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      status = newValue;
                    }
                  },
                  items: <String>['Pending', 'Shipped', 'Delivered', 'Cancelled']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  decoration: const InputDecoration(labelText: 'Status'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final newOrder = Order(
                    medication: medicationController.text,
                    supplier: supplierController.text,
                    status: status,
                  );
                  await context.read<OrderRepository>().addOrder(newOrder);
                  Navigator.of(context).pop();
                  _refreshOrders();
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Order>>(
        future: _ordersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No orders found.'));
          } else {
            final orders = snapshot.data!;
            return ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  elevation: 3,
                  margin:
                      const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  child: ListTile(
                    title: Text(order.medication),
                    subtitle: Text(order.supplier),
                    trailing: Text(order.status),
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddOrderDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
