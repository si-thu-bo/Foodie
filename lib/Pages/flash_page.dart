import 'package:flutter/material.dart';
import 'package:foodie/helper/triangle_painter.dart';
import 'package:foodie/utils/consts.dart';

class Flashpage extends StatefulWidget {
  const Flashpage({super.key});

  @override
  State<Flashpage> createState() => _FlashpageState();
}

class _FlashpageState extends State<Flashpage> {
  _loadData() async {
    await Future.delayed(Duration(seconds: 3));
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  void initState() {
    _loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          CustomPaint(painter: Trianglepainter(mSize)),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Food Monkey',
                  style: TextStyle(
                    fontSize: 40,
                    fontFamily: 'Title',
                    fontWeight: FontWeight.bold,
                    color: NOMAL_COLOR,
                  ),
                ),
              ),
              SizedBox(height: 35),
              Center(child: Image.asset('assets/images/FoodMonkey.png')),
              SizedBox(height: 30),
              Center(child: CircularProgressIndicator()),
            ],
          ),
        ],
      ),
    );
  }
}
