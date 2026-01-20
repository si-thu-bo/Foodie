class Order {
  final List<OrderItem> items;

  Order({required this.items});
  factory Order.fromJson(Map<String, dynamic> json) {
    var jsonItems = json['items'] as List;
    List<OrderItem> itemsList =
        jsonItems.map((i) => OrderItem.fromJson(i)).toList();
    return Order(items: itemsList);
  }
  Map<String, dynamic> toJson() {
    return {'items': items.map((i) => i.toJson()).toList()};
  }
}

class OrderItem {
  final String id;
  final int count;
  OrderItem({required this.id, required this.count});
  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(id: json['id'], count: json['count']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'count': count};
  }
}
