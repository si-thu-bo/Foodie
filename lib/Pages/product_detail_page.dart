import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:foodie/helper/cart_widget.dart';
import 'package:foodie/helper/feature_table.dart';
import 'package:foodie/models/product_model.dart';
import 'package:foodie/utils/consts.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() =>
      _ProductDetailPageState(product: product);
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  Product product;
  _ProductDetailPageState({required this.product});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [CartWidget()],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 150,
              child: Swiper(
                autoplay: true,
                viewportFraction: 0.6,
                scale: 0.5,
                duration: 1000,
                itemCount: product.images.length,
                itemBuilder:
                    (context, index) => Image.network(product.images[index]),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _makeRichText('Price', "\t ${product.price} Ks"),
                _makeRichText('Size', "\tLarge size"),
                _makeRichText('Promo', "\tCocacola Free"),
              ],
            ),
            SizedBox(height: 20),
            Padding(padding: const EdgeInsets.all(10.0), child: FeatureTable(product: product)),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                product.desc,
                textAlign: TextAlign.justify,
                style: TextStyle(
                  color: NOMAL_COLOR,
                  fontFamily: 'Burmese',
                  fontSize: 16,
                ),
              ),
            ),
            Text(
              'Wanarry',
              style: TextStyle(
                color: Colors.pinkAccent,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Image.asset('assets/images/7_Day_Return_Warrranty.png'),
            ),
          ],
        ),
      ),
    );
  }

  _makeRichText(text1, text2) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "$text1\n",
            style: TextStyle(
              color: ACCENT_COLOR,
              fontSize: 25.0,
              fontFamily: 'Title',
            ),
          ),
          TextSpan(
            text: "$text2",
            style: TextStyle(
              color: ACCENT_COLOR,
              fontSize: 18.0,
              fontFamily: 'Title',
            ),
          ),
        ],
      ),
    );
  }
}
