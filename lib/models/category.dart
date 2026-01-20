class Category {
  final String id, name, image, created;
  final List<SubCat> subcats;

  Category({
    required this.id,
    required this.name,
    required this.image,
    required this.created,
    required this.subcats,
  });

  factory Category.fromJson(dynamic data) {
    List subList = data['subcats'] as List;
    List<SubCat> subcats = subList.map((sub) => SubCat.fromJson(sub)).toList();
    return Category(
      id: data['_id'],
      name: data['name'],
      image: data['image'].replaceAll('127.0.0.1','10.0.2.2' ),
      created: data['created'],
      subcats: subcats,
    );
  }
}

class SubCat {
  final String id, name, image, catId, created;
  List<ChildCat> childcats;
  SubCat({
    required this.id,
    required this.name,
    required this.image,
    required this.catId,
    required this.created,
    required this.childcats,
  });

  factory SubCat.fromJson(dynamic data) {
    List childList = data['childcats'] as List;
    List<ChildCat> childcats =
        childList.map((ch) => ChildCat.fromJson(ch)).toList();
    return SubCat(
      id: data['_id'],
      name: data['name'],
      image: data['image'],
      catId: data['catId'],
      created: data['created'],
      childcats: childcats,
    );
  }
}

class ChildCat {
  final String id, name, subcatId, image, created;
  ChildCat({
    required this.id,
    required this.name,
    required this.subcatId,
    required this.image,
    required this.created,
  });

  factory ChildCat.fromJson(dynamic data) {
    return ChildCat(
      id: data['_id'],
      name: data['name'],
      subcatId: data['subcatId'],
      image: data['image'],
      created: data['created'],
    );
  }
}
