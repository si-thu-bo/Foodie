import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodie/providers/CartProvider.dart';
import 'package:foodie/utils/consts.dart';

class CartWidget extends ConsumerWidget {
  const CartWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartProducts = ref.watch(cartNotifierProvider);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, '/cart');
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(Icons.shopping_cart, size: 40),
            Positioned(
              right: -5,
              top: -10,
              child: Container(
                padding: EdgeInsets.all(2),
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: ACCENT_COLOR,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                  child: Text(
                    cartProducts.length.toString(),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: NOMAL_COLOR,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
