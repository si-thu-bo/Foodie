import 'package:flutter/material.dart';
import 'package:foodie/Pages/product_detail_page.dart';
import 'package:foodie/helper/cart_widget.dart';
import 'package:foodie/models/product_model.dart';
import 'package:foodie/utils/api.dart';
import 'package:foodie/utils/Vary.dart';
import 'package:foodie/utils/consts.dart';

class Previewpage extends StatefulWidget {
  final String id;
  const Previewpage({super.key, required this.id});

  @override
  State<Previewpage> createState() => _PreviewpageState(id: id);
}

class _PreviewpageState extends State<Previewpage> {
  String id;
  _PreviewpageState({required this.id});

  bool _isLoading = false;
  Product product = Vary.products[0];
  _loadProduct() async {
    setState(() {
      _isLoading = true;
    });
    product = await Api.productById(id: id);
    setState(() {
      _isLoading = false;
    });
  }

  @override
  void initState() {
    _loadProduct();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          product.name,
          style: TextStyle(
            fontSize: 30.0,
            fontWeight: FontWeight.bold,
            fontFamily: 'Title',
            color: NOMAL_COLOR,
          ),
        ),
        actions: [CartWidget()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child:
            _isLoading
                ? CircularProgressIndicator()
                : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Center(
                      child: Image.network(
                        product.images[0],
                        width: 120,
                        height: 140,
                      ),
                    ),
                    SizedBox(height: 20),
                    _makeRichText('Price', '\t\t\t\t ${product.price} Ks'),
                    SizedBox(height: 20),
                    _makeRichText('Size', '\t\t\t\tLarge size'),
                    SizedBox(height: 20),
                    _makeRichText('Promo', '\t\t\t\tOne Cocacola'),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {
                            Vary.addToCart(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${product.name} is added to cart!',
                                ),
                              ),
                            );
                            setState(() {});
                          },
                          style: _makeTBStyle(),
                          child: Row(
                            children: [
                              Icon(
                                Icons.shopping_cart,
                                color: Colors.white,
                                size: 30,
                              ),
                              SizedBox(width: 10),
                              Text('Buy Now', style: _makeTStyle()),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return ProductDetailPage(product: product);
                                },
                              ),
                            );
                          },
                          style: _makeTBStyle(),
                          child: Text('Detail', style: _makeTStyle()),
                        ),
                      ],
                    ),
                  ],
                ),
      ),
    );
  }

  _makeTStyle() {
    return TextStyle(color: Colors.white, fontFamily: 'Title', fontSize: 20.0);
  }

  _makeTBStyle() {
    return TextButton.styleFrom(
      backgroundColor: NOMAL_COLOR,
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    );
  }

  _makeRichText(text1, text2) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "${text1}\n",
            style: TextStyle(
              color: ACCENT_COLOR,
              fontSize: 45.0,
              fontFamily: 'Title',
            ),
          ),
          TextSpan(
            text: "$text2",
            style: TextStyle(
              color: ACCENT_COLOR,
              fontSize: 25.0,
              fontFamily: 'Title',
            ),
          ),
        ],
      ),
    );
  }
}
