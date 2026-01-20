import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodie/Pages/history_page.dart';
import 'package:foodie/Pages/product_page.dart';
import 'package:foodie/models/category.dart';
import 'package:foodie/providers/ApiProvider.dart';
import 'package:foodie/utils/Vary.dart';
import 'package:foodie/utils/consts.dart';

class Homepage extends ConsumerWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoryProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          Vary.user != null
              ? Text(
                Vary.user!.name,
                style: TextStyle(
                  color: ACCENT_COLOR,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'English',
                ),
              )
              : SizedBox(),
          Vary.user != null
              ? InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HistoryPage()),
                  );
                },
                child: Icon(Icons.history),
              )
              : SizedBox(),
          Vary.user != null
              ? InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/chat');
                },
                child: Icon(Icons.chat),
              )
              : SizedBox(),
          Vary.user == null
              ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: InkWell(
                  onTap: () {
                    // Navigator.pushNamed(context, '/login').then((value) {
                    //   setState(() {});
                    // });
                  },
                  child: Icon(Icons.person),
                ),
              )
              : SizedBox(),
        ],
      ),
      body: SingleChildScrollView(
        child: categories.when(
          data: (cats) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _makeTitleText('Hot Items'),
                SizedBox(height: 20),
                _makeSlide(cats),
                SizedBox(height: 10),
                _makeTitleText('Categories'),
                SizedBox(
                  height: 500,
                  child: GridView.builder(
                    itemCount: cats.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemBuilder:
                        (context, index) =>
                            _makeCategoryAction(context, cats[index]),
                    //_makeCategoryAction(cats[index]),
                  ),
                ),
              ],
            );
          },
          error: (error, stack) {
            return Center(child: Text('Error loading categories.'));
          },
          loading: () => Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }

  _makeCategoryAction(BuildContext context, Category cat) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductPage(catId: cat.id)),
        );
      },
      child: Card(
        color: NOMAL_COLOR,
        child: Column(
          children: [
            Container(
              // color: ACCENT_COLOR,
              decoration: BoxDecoration(
                color: ACCENT_COLOR,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              height: 50,
              child: Center(
                child: Text(
                  cat.name,
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Title',
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            Image.network(cat.image, width: 120, height: 120),
          ],
        ),
      ),
    );
  }

  _makeSlide(List<Category> cats) {
    return SizedBox(
      height: 150,
      child: Swiper(
        itemCount: cats.length,
        scale: 0.5,
        viewportFraction: 0.6,
        duration: 1000,
        autoplay: true,
        itemBuilder: (context, index) {
          return Image.network(cats[index].image);
        },
      ),
    );
  }

  _makeTitleText(text) {
    return Container(
      padding: EdgeInsets.fromLTRB(10, 2, 100, 2),
      decoration: BoxDecoration(
        color: SECONDARY_COLOR,
        borderRadius: BorderRadius.only(topRight: Radius.circular(40)),
      ),

      child: Text(
        text,
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          fontFamily: 'Title',
          color: NOMAL_COLOR,
        ),
      ),
    );
  }
}
