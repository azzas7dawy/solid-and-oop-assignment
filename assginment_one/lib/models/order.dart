import 'package:assginment_one/models/drank.dart';

import '';
// ---------- Encapsulation ----------
class Order {
  final String customerName;
  final Drink drink;
  final String specialInstructions;
  OrderStatus _status = OrderStatus.pending;

  Order(this.customerName, this.drink, {this.specialInstructions = ""});

  void markCompleted() => _status = OrderStatus.completed;
  void cancel() => _status = OrderStatus.canceled;
  void reset() => _status = OrderStatus.pending;

  bool get isCompleted => _status == OrderStatus.completed;
  bool get isPending => _status == OrderStatus.pending;
  bool get isCanceled => _status == OrderStatus.canceled;

  OrderStatus get status => _status;
}

enum OrderStatus { pending, completed, canceled }