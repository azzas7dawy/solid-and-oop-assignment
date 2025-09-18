

import 'package:assginment_one/dashbord_card.dart';
import 'package:assginment_one/main.dart';
import 'package:assginment_one/models/order.dart';
import 'package:assginment_one/models/report.dart';
import 'package:assginment_one/order_tile.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  final List<Order> orders;

  const DashboardScreen({super.key, required this.orders});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    int pending = widget.orders.where((o) => o.isPending).length;
    int completed = widget.orders.where((o) => o.isCompleted).length;
    int canceled = widget.orders.where((o) => o.isCanceled).length;

    ReportGenerator reportGenerator = ReportGenerator();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Ahwa Manager"),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () {
              String report = reportGenerator.generateDailyReport(widget.orders);
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Daily Report"),
                  content: Text(report),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Close"))
                  ],
                ),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            DashboardCard(
              title: "Pending Orders",
              value: pending.toString(),
              color: Colors.orange,
            ),
            DashboardCard(
              title: "Completed Orders",
              value: completed.toString(),
              color: Colors.green,
            ),
            DashboardCard(
              title: "Canceled Orders",
              value: canceled.toString(),
              color: Colors.red,
            ),
            const SizedBox(height: 20),
            const Text("Orders Details:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...widget.orders
                .map((o) => OrderTile(
                      order: o,
                      onStatusChange: () {
                        setState(() {}); // refresh UI when status changes
                      },
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }
}