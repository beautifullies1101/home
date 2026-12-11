void main() {
  var raf = Coffee(name: "Раф", price: 1200, description: "Кофе с молоком");
  var americano = Coffee(
    name: "Американо",
    price: 900,
    description: "Чёрный кофе",
  );
  var greenTea = Tea(name: "Зелёный чай", price: 700, description: "чай");
  var order = Order(promoCode: "Додо10");
  order.addDrink(raf);
  order.addDrink(americano);
  order.addDrink(greenTea);
  order.printReceipt();
  var payment = CardPayment();
  payment.pay(order.finalPrice());
}

class Drink {
  String name;
  double price;
  String description;
  Drink({required this.name, required this.price, required this.description});
  void showInfo() {
    print("$name — $price тг");
    print(description);
  }
}

class Coffee extends Drink {
  Coffee({
    required super.name,
    required super.price,
    required super.description,
  });
}

class Tea extends Drink {
  Tea({required super.name, required super.price, required super.description});
}

class Order {
  List<Drink> _drinks = [];
  String? promoCode;
  Order({this.promoCode});
  void addDrink(Drink drink) {
    _drinks.add(drink);
  }

  double total() {
    double sum = 0;
    for (var drink in _drinks) {
      sum = sum + drink.price;
    }
    return sum;
  }

  double discount() {
    if (promoCode == "Додо10") {
      return total() * 0.10;
    }
    return 0;
  }

  double finalPrice() {
    return total() - discount();
  }

  void printReceipt() {
    print("========================");
    print("   DASTAN COFFEE");
    print("========================");
    for (var drink in _drinks) {
      drink.showInfo();
    }
    print("------------------------");
    print("Сумма: ${total()} тг");
    print("Промокод: ${promoCode ?? "Нет"}");
    print("Скидка: ${discount()} тг");
    print("ИТОГО: ${finalPrice()} тг");
    print("========================");
  }
}

abstract class Payment {
  void pay(double amount);
}

class CardPayment implements Payment {
  @override
  void pay(double amount) {
    print("Оплата картой: $amount тг");
    print("Платёж успешно выполнен!");
  }
}

class CashPayment implements Payment {
  @override
  void pay(double amount) {
    print("Оплата наличными: $amount тг");
    print("Спасибо за покупку!");
  }
}
