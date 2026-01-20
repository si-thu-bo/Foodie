import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodie/Pages/cart_page.dart';
import 'package:foodie/Pages/chat_page.dart';
import 'package:foodie/Pages/flash_page.dart';
import 'package:foodie/Pages/home_page.dart';
import 'package:foodie/Pages/login_page.dart';
import 'package:foodie/Pages/register_page.dart';


void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodie App',
      routes: {
        '/': (context) => Flashpage(),
        '/home': (context) => Homepage(),
        '/cart' : (context) => CartPage(),
        '/login' : (context) => LoginPage(),
        '/register' : (context) => RegisterPage(), 
        '/chat' : (context) => ChatPage()
      },
    );
  }
}
