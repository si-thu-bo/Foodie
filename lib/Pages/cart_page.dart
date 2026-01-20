import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodie/models/product_model.dart';
import 'package:foodie/providers/ApiProvider.dart';
import 'package:foodie/providers/CartProvider.dart';
import 'package:foodie/utils/Vary.dart';
import 'package:foodie/utils/consts.dart';

class CartPage extends ConsumerStatefulWidget {
  const CartPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  @override
  Widget build(BuildContext context) {
    final cartProducts = ref.watch(cartNotifierProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Your Cart',
          style: TextStyle(
            fontSize: 30,
            color: ACCENT_COLOR,
            fontWeight: FontWeight.bold,
            fontFamily: 'English',
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartProducts.length,
              itemBuilder: (context, index) {
                return _buildCard(cartProducts.elementAt(index));
              },
            ),
          ),
          _buildContainer(),
        ],
      ),
    );
  }

  _buildCard(Product product) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox(
          child: Card(
            child: Row(
              children: [
                Image.network(product.images[0], width: 70, height: 90),
                Expanded(
                  child: Column(
                    children: [
                      Text(product.name),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text(
                                'Total = ${product.price * product.count} Ks ',
                                style: TextStyle(
                                  fontFamily: 'English',
                                  fontWeight: FontWeight.bold,
                                  color: NOMAL_COLOR,
                                ),
                              ),
                              Text(
                                '${product.price} Ks',
                                style: TextStyle(
                                  fontFamily: 'English',
                                  fontWeight: FontWeight.bold,
                                  color: NOMAL_COLOR,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  ref
                                      .read(cartNotifierProvider.notifier)
                                      .removeProductCount(product);
                                },
                                child: Container(
                                  width: 25,
                                  height: 25,
                                  decoration: BoxDecoration(
                                    color: NOMAL_COLOR,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(13),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.remove,
                                    color: PRIMARY_COLOR,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  product.count.toString(),
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: NOMAL_COLOR,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'English',
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  ref
                                      .read(cartNotifierProvider.notifier)
                                      .addProductCount(product);
                                },
                                child: Container(
                                  width: 25,
                                  height: 25,
                                  decoration: BoxDecoration(
                                    color: NOMAL_COLOR,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(13),
                                    ),
                                  ),
                                  child: Icon(Icons.add, color: PRIMARY_COLOR),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: 2,
          top: -2,
          child: InkWell(
            onTap: () {
              ref.read(cartNotifierProvider.notifier).removeProduct(product);
            },
            child: Container(
              height: 25,
              width: 25,
              decoration: BoxDecoration(
                color: ACCENT_COLOR,
                borderRadius: BorderRadius.all(Radius.circular(13)),
              ),
              child: Center(
                child: Icon(Icons.close, color: PRIMARY_COLOR, size: 18),
              ),
            ),
          ),
        ),
      ],
    );
  }

  _buildContainer() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: ACCENT_COLOR,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                'SubTotal: ',
                style: TextStyle(
                  color: PRIMARY_COLOR,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  fontFamily: 'Title',
                ),
              ),
              Text(
                '${ref.watch(cartTotalProvider)} Ks',
                style: TextStyle(
                  color: PRIMARY_COLOR,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  fontFamily: 'Title',
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: PRIMARY_COLOR,
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
            onPressed: () async {
              if (Vary.user == null) {
                Navigator.pushNamed(context, '/login');
                return;
              } else {
                List<Map> items = ref.watch(genOrderProvider);
                String json = jsonEncode({"items": items});
                ref.read(orderProvider(json).future).then((val) {
                  if (val) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Order place sucessfully!')),
                    );
                    Navigator.pushNamed(context, '/home');
                  } else {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Order fail!')));
                  }
                });
              }
            },
            child: Text(
              'Order Now',
              style: TextStyle(
                color: NOMAL_COLOR,
                fontWeight: FontWeight.bold,
                fontSize: 25,
                fontFamily: 'Title',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
