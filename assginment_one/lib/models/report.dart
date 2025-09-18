

// ---------- Single Responsibility Principle ----------



import 'package:assginment_one/models/order.dart';

class ReportGenerator {
  String generateDailyReport(List<Order> orders) {
    int totalOrders = orders.length;
    int completed = orders.where((o) => o.isCompleted).length;
    int pending = orders.where((o) => o.isPending).length;
    int canceled = orders.where((o) => o.isCanceled).length;

    // Count drinks frequency
    Map<String, int> drinkCount = {};
    for (var order in orders) {
      if (order.isCompleted) {
        drinkCount[order.drink.name] =
            (drinkCount[order.drink.name] ?? 0) + 1;
      }
    }

    String topSelling =
        drinkCount.isNotEmpty ? drinkCount.keys.first : "No sales yet";
    if (drinkCount.isNotEmpty) {
      topSelling = drinkCount.entries
          .reduce((a, b) => a.value > b.value ? a : b)
          .key;
    }

    return '''
Daily Report:
----------------------
Total Orders: $totalOrders
Completed: $completed
Pending: $pending
Canceled: $canceled

Top-Selling Drink: $topSelling
''';
  }
}