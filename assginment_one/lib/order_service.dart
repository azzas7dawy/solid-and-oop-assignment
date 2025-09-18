// ---------- Dependency Inversion Principle ----------
import 'package:assginment_one/models/order.dart';
import 'package:assginment_one/models/report.dart';

class OrderService {
  final ReportGenerator reportGenerator;

  OrderService(this.reportGenerator);

  void generateReports(List<Order> orders) {
    reportGenerator.generateDailyReport(orders);
  }
}
