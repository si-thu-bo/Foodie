import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodie/models/product_model.dart';

class CartNotifier extends Notifier<Set<Product>> {
  @override
  Set<Product> build() {
    return {};
  }

  void addProduct(Product product) {
    if (!state.contains(product)) {
      state = {...state, product};
    }
  }

  void removeProduct(Product product) {
    if (state.contains(product)) {
      product.count = 1;
      state = {...state}..remove(product);
    }
  }

  void addProductCount(Product product) {
    if (state.contains(product)) {
      product.count++;
      state = {...state};
    }
  }

  void removeProductCount(Product product) {
    if (state.contains(product)) {
      if (product.count > 1) {
        product.count--;
        state = {...state};
      }
    }
  }

  void resetProduct() {
    state = {};
  }
}

final cartNotifierProvider = NotifierProvider<CartNotifier, Set<Product>>(
  () => CartNotifier(),
);

num cartTotal(ref) {
  final cartProducts = ref.watch(cartNotifierProvider);
  num total = 0;
  for (var product in cartProducts) {
    total += product.price * product.count;
  }
  return total;
}

final cartTotalProvider = Provider<num>((ref) {
  return cartTotal(ref);
});

List<Map> genOrder(ref) {
  final cartProducts = ref.watch(cartNotifierProvider);
  List<Map> items = [];
  for (var product in cartProducts) {
    items.add({"id": product.id, "count": product.count});
  }
  return items;
}

final genOrderProvider = Provider<List<Map>>((ref) {
  return genOrder(ref);
});
