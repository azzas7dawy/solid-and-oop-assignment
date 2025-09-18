
// ---------- Inheritance & Polymorphism ----------
abstract class Drink {
  String get name;
}

class Shai extends Drink {
  @override
  String get name => "Shai with milk";
}

class TurkishCoffee extends Drink {
  @override
  String get name => "Turkish Coffee";
}

class Hibiscus extends Drink {
  @override
  String get name => "Hibiscus Tea";
}