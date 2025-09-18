

import 'package:assginment_one/models/order.dart';
import 'package:flutter/material.dart';

class OrderTile extends StatelessWidget {
  final Order order;
  final VoidCallback onStatusChange;

  const OrderTile({super.key, required this.order, required this.onStatusChange});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String statusText;

    switch (order.status) {
      case OrderStatus.pending:
        statusColor = Colors.orange;
        statusText = "Pending";
        break;
      case OrderStatus.completed:
        statusColor = Colors.green;
        statusText = "Completed";
        break;
      case OrderStatus.canceled:
        statusColor = Colors.red;
        statusText = "Canceled";
        break;
    }

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text("${order.customerName} - ${order.drink.name}"),
        subtitle: Text(order.specialInstructions.isNotEmpty
            ? "Note: ${order.specialInstructions}"
            : "No special instructions"),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == "Complete") order.markCompleted();
            if (value == "Cancel") order.cancel();
            if (value == "Reset") order.reset();
            onStatusChange();
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: "Complete", child: Text("Mark Completed")),
            const PopupMenuItem(value: "Cancel", child: Text("Cancel Order")),
            const PopupMenuItem(value: "Reset", child: Text("Reset to Pending")),
          ],
          child: Text(
            statusText,
            style: TextStyle(
                color: statusColor, fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
