import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodie/Pages/preview_page.dart';
import 'package:foodie/helper/cart_widget.dart';
import 'package:foodie/models/product_model.dart';
import 'package:foodie/models/category.dart';
import 'package:foodie/providers/ApiProvider.dart';
import 'package:foodie/providers/CartProvider.dart';
import 'package:foodie/utils/consts.dart';

class ProductPage extends ConsumerStatefulWidget {
  final String catId;
  const ProductPage({super.key, required this.catId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ProductPageState(catId: catId);
}

class _ProductPageState extends ConsumerState<ProductPage> {
  String catId;
  _ProductPageState({required this.catId});
  int currentPage = 1;
  Map<String, dynamic> params = {"id": "", "page": 1};

  @override
  void initState() {
    params['id'] = catId; 
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoryProvider);
    final catProducts = ref.watch(productProvider(params));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Proudcts',
          style: TextStyle(
            fontFamily: 'Title',
            color: NOMAL_COLOR,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [CartWidget()],
      ),
      body: Column(
        children: [
          categories.when(
            data: (cats) {
              return _makeNavbar(cats);
            },
            error: (error, stack) => Text('Error loadin categories..'),
            loading: () => Center(child: CircularProgressIndicator()),
          ),
          Expanded(
            child: catProducts.when(
              data: (products) {
                return _makeProductGrip(products);
              },
              error: (error, stackTrace) => Text('Error loading prducts..'),
              loading: () => Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      ),
    );
  }

  _makeProductGrip(List<Product> products) {
    return GridView.builder(
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) => _makeProduct(products[index]),
    );
  }

  _makeProduct(Product product) {
    return Card(
      child: Column(
        children: [
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Text(
              product.name,
              style: TextStyle(
                fontFamily: 'Title',
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
                color: NOMAL_COLOR,
              ),
            ),
          ),
          Image.network(product.images[0], height: 100),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    ref.read(cartNotifierProvider.notifier).addProduct(product);
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   SnackBar(
                    //     content: Text('${product.name} is added to cart!'),
                    //   ),
                    // );
                  },
                  child: Icon(
                    Icons.shopping_cart,
                    size: 32,
                    color: ACCENT_COLOR,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return Previewpage(id: product.id);
                        },
                      ),
                    );
                  },
                  child: Icon(
                    Icons.remove_red_eye,
                    size: 32,
                    color: ACCENT_COLOR,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _makeNavbar(List<Category> cats) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        itemBuilder: (context, index) {
          Category cat = cats[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: InkWell(
              onTap: () {
                // currentIndex = index;
                // catId = cat.id;
                // _loadProduct();
              },
              child: Column(
                children: [
                  Text(cat.name),
                  SizedBox(height: 5),
                  Container(
                    width: 100,
                    height: 5,
                    // color:
                    // index == currentIndex
                    //     ? ACCENT_COLOR
                    //     : Colors.transparent,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}