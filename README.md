In this implementation, I applied three SOLID principles together with core OOP concepts.

I used the Single Responsibility Principle (SRP) by separating the reporting logic into the ReportGenerator class, so the Order class is only responsible for order details, not report generation.

The Open/Closed Principle (OCP) is applied in the DashboardWidget abstraction: I can easily add new dashboard widgets (e.g., "Top Customers") without modifying the existing code.

The Dependency Inversion Principle (DIP) is implemented in the OrderService, which depends on the ReportGenerator abstraction instead of a concrete implementation.


For OOP concepts, I applied Encapsulation by keeping _isCompleted private and exposing it only through methods.
Inheritance and Polymorphism are shown in the Drink hierarchy (Shai, TurkishCoffee, Hibiscus), which allows treating all drinks as a single abstract type.
These principles make the code modular, reusable, and maintainable,
aligning with the object-oriented thought process of modularity and abstraction  
 Demo Vidoe>>>https://drive.google.com/drive/folders/1eVnEKs9y54EKLkwtu-Nig6k5Hf4aZO7A
