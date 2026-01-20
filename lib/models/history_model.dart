class History {
  final String id;
  final List<Item> items;
  final DateTime created;
  final String user;
  final int total;

  History({
    required this.id,
    required this.items,
    required this.created,
    required this.user,
    required this.total,
  });

  factory History.fromJson(Map<String, dynamic> json) {
    var itemsFromJson = json['items'] as List;
    List<Item> itemLists = itemsFromJson.map((i) => Item.fromJson(i)).toList();

    return History(
      id: json['_id'],
      items: itemLists,
      created: DateTime.parse(json['created']),
      user: json['user'],
      total: json['total'],
    );
  }
}

class Item {
  final String id;
  final String order;
  final int count;
  final String productId;
  final List<String> images;
  final String name;
  final int price;
  final String status;
  final DateTime created;

  Item({
    required this.id,
    required this.order,
    required this.count,
    required this.productId,
    required this.name,
    required this.price,
    required this.status,
    required this.created,
    required this.images,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['_id'],
      order: json['order'],
      count: json['count'],
      productId: json['productId'],
      name: json['name'],
      price: json['price'],
      status: json['status'],
      created: DateTime.parse(json['created']),
      images: List<String>.from(
        json['images'].map((url) => url.replaceAll('127.0.0.1', '10.0.2.2')),
      ),
    );
  }
}
