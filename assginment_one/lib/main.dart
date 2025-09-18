import 'package:assginment_one/dashboard.dart';
import 'package:assginment_one/models/drank.dart';
import 'package:assginment_one/models/order.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const SmartAhwaApp());
}

class SmartAhwaApp extends StatelessWidget {
  const SmartAhwaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Create sample orders
    List<Order> orders = [
      Order("Omer Ahmed", Shai(), specialInstructions: "Extra mint"),
      Order("Nada Rizk", TurkishCoffee()),
      Order("Mona Ali", Hibiscus()),
      Order("Ahmed Gamal", Shai(), specialInstructions: "Less sugar"),
      Order("Sara Youssef", TurkishCoffee(), specialInstructions: "No sugar"),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardScreen(orders: orders),
    );
  }
}



enum OrderStatus { pending, completed, canceled }

