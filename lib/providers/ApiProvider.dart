import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodie/models/history_model.dart';
import 'package:foodie/models/product_model.dart';
import 'package:foodie/models/category.dart';
import 'package:foodie/providers/CartProvider.dart';
import 'package:foodie/utils/api.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ApiProvider.g.dart';

@riverpod
Api api(ref) {
  return Api(); 
}

final categoryProvider = FutureProvider.autoDispose<List<Category>>((
  ref,
) async {
  final apiService = ref.watch(apiProvider);
  return apiService.getAllCats();
});

final productProvider = FutureProvider.autoDispose
    .family<List<Product>, Map<String, dynamic>>((ref, params) async {
      final apiService = ref.watch(apiProvider);
      final id = params['id'];
      final page = params['page'];
      return apiService.catProducts(id: id, page: page);
    });

final loginProvider = FutureProvider.autoDispose.family<bool, String>((
  ref,
  json,
) async {
  final apiService = ref.watch(apiProvider);
  return apiService.login(json: json);
});

final registerProvider = FutureProvider.autoDispose.family<bool, String>((
  ref,
  json,
) async {
  final apiService = ref.watch(apiProvider);
  return apiService.register(json: json);
});

final orderProvider = FutureProvider.family<bool, String>((ref, json) async {
  final apiService = ref.watch(apiProvider);
  bool bol = await apiService.uploadOrder(json: json);
  if (bol) {
    try {
      ref.read(cartNotifierProvider.notifier).resetProduct();
    } catch (e) {
      print("Error: $e");
    }
  }
  print(bol);
  return bol;
});

final historyProvider = FutureProvider.autoDispose<List<History>>((ref) async {
  final apiService = ref.watch(apiProvider);
  return apiService.getHistory();
});
