import 'dart:convert';

import 'package:foodie/models/order_model.dart';
import 'package:foodie/models/product_model.dart';
import 'package:foodie/models/user_model.dart';

class Vary {
  static User? user;
  static String token = "";
  
  static List<Product> products = [];
  static Set<Product> cartProducts = {};

  static void addToCart(Product product) {
    if (!cartProducts.contains(product)) {
      cartProducts.add(product);
    }
  }

  static void removeFromCart(Product product) {
    if (cartProducts.contains(product)) {
      cartProducts.remove(product);
    }
  }

  static int get cartTotal {
    int total = 0;
    for (var product in cartProducts) {
      total += product.price * product.count;
    }
    return total;
  }

  static genOrder() {
    List<OrderItem> items = [];
    for (var product in cartProducts) {
      items.add(OrderItem(id: product.id, count: product.count));
    }
    Order order = Order(items: items);
    return jsonEncode(order.toJson());
  }

  static String getDate(DateTime date) {
    return "${date.day}-${date.month}-${date.year}";
  }

  static String getTime(DateTime date) {
    return "${date.hour} : ${date.minute}";
  }
}
