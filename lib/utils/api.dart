// ignore: file_names
import 'dart:convert';
import 'package:foodie/models/category.dart';
import 'package:foodie/models/product_model.dart';

import 'package:foodie/models/history_model.dart';
import 'package:foodie/models/user_model.dart';
import 'package:foodie/utils/Vary.dart';
import 'package:foodie/utils/consts.dart';
import 'package:http/http.dart' as http;

class Api {
  Future<List<Category>> getAllCats() async {
    Uri uri = Uri.parse("$API_URL/cats");

    var response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception("Failed to load categories");
    }
    var responseData = jsonDecode(response.body);
    List lisy = responseData['result'];
    return lisy.map((e) => Category.fromJson(e)).toList();
  }

  Future<List<Product>> catProducts({id, page}) async {
    Uri uri = Uri.parse("$API_URL/products/bycat/$page/$id");
    var response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to load products by Cat');
    }
    var responseData = jsonDecode(response.body);
    List lisy = responseData['result'];
    List<Product> products =
        lisy.map((product) => Product.fromJson(product)).toList();
    Vary.products = products;
    return products;
  }

  static Future<Product> productById({id}) async {
    Uri uri = Uri.parse("$API_URL/products/single/$id");
    var response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to load products by Id');
    }
    var responseData = jsonDecode(response.body);
    return Product.fromJson(responseData['result']);
  }

  static Future<bool> getMe() async {
    Uri uri = Uri.parse('$API_URL/me');
    var response = await http.get(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Vary.token}",
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Fail to load user data!');
    }

    var responseData = jsonDecode(response.body);
    Vary.user = User.fromJson(responseData['result']);
    return true;
  }

  Future<bool> login({json}) async {
    Uri uri = Uri.parse("$API_URL/login");
    var response = await http.post(
      uri,
      body: json,
      headers: {"Content-Type": "application/json"},
    );
    if (response.statusCode != 200) {
      throw Exception('Login Failed!');
    }
    var responseData = jsonDecode(response.body);
    Vary.token = responseData['result'];
    await getMe();
    return true;
  }

  Future<bool> register({json}) async {
    Uri uri = Uri.parse('$API_URL/register');
    var response = await http.post(
      uri,
      body: json,
      headers: {"Content-Type": "application/json"},
    );
    if (response.statusCode != 200) {
      throw Exception('Fail to register!');
    }
    return true;
  }

  Future<bool> uploadOrder({json}) async {
    Uri uri = Uri.parse('$API_URL/order');
    var response = await http.post(
      uri,
      body: json,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Vary.token}",
      },
    );
    if (response.statusCode != 200) {
      throw Exception('Order Upload Fail!');
    }
    return true;
  }

   Future<List<History>> getHistory() async {
    Uri uri = Uri.parse('$API_URL/myorders');
    var response = await http.get(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Vary.token}",
      },
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to load history');
    }

    var responseData = jsonDecode(response.body);
    List listy = responseData['result'];
    return listy.map((h) => History.fromJson(h)).toList();
  }
}
