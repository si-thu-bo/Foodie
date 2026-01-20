class Product {
  final String id;
  final String name;
  final int price;
  final String desc;
  final List<String> images;
  final String content;
  final List<String> colors;
  final String category;
  final String subcat;
  final String childcat;
  final DateTime created;
  int count = 1; 

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.desc,
    required this.images,
    required this.content,
    required this.colors,
    required this.category,
    required this.subcat,
    required this.childcat,
    required this.created,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'],
      name: json['name'],
      price: json['price'],
      desc: json['desc'],
      images: List<String>.from(
        json['images'].map((url) {
          return url.replaceFirst('127.0.0.1', '10.0.2.2');
        }),
      ),
      content: json['content'],
      colors: List<String>.from(json['colors']),
      category: json['category'],
      subcat: json['subcat'],
      childcat: json['childcat'],
      created: DateTime.parse(json['created']),
    );
  }
}
