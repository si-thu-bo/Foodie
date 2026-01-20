import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodie/helper/triangle_painter.dart';
import 'package:foodie/providers/ApiProvider.dart';
import 'package:foodie/utils/consts.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _pwController = TextEditingController();
  var _obsecure = true;

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            CustomPaint(painter: Trianglepainter(mSize)),
            Column(
              children: [
                SizedBox(height: 50),
                Image.asset('assets/images/FoodMonkey.png'),
                SizedBox(height: 20),
                Text(
                  'Register',
                  style: TextStyle(
                    color: NOMAL_COLOR,
                    fontSize: 45.0,
                    fontFamily: 'Title',
                  ),
                ),
                SizedBox(height: 20),
                Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          keyboardType: TextInputType.text,
                          validator: (v) {
                            if (v!.isEmpty) {
                              return 'နာမည်ဖြည့်ပါ';
                            }
                            if (v.length < 4) {
                              return 'နာမည်အပြည့်အစုံဖြည့်ပါ။';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.person),
                            label: Text('Name'),
                            labelStyle: TextStyle(color: NOMAL_COLOR),
                            enabledBorder: _getBorder(),
                            focusedBorder: _getBorder(),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (v) {
                            if (v!.isEmpty) {
                              return 'Email ထည့်ပါ';
                            }
                            if (v.length < 10) {
                              return 'Email အပြည့်အစုံဖြည့်ပါ။';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.email),
                            label: Text('Email'),
                            labelStyle: TextStyle(color: NOMAL_COLOR),
                            enabledBorder: _getBorder(),
                            focusedBorder: _getBorder(),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          validator: (v) {
                            if (v!.isEmpty) {
                              return 'Phone Number ထည့်ပါ';
                            }
                            if (v.length < 7) {
                              return 'Phone နံပါတ်မှားနေတယ်';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.phone),
                            label: Text('Phone'),
                            labelStyle: TextStyle(color: NOMAL_COLOR),
                            enabledBorder: _getBorder(),
                            focusedBorder: _getBorder(),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          obscureText: _obsecure,
                          controller: _pwController,
                          keyboardType: TextInputType.visiblePassword,
                          validator: (v) {
                            if (v!.isEmpty) {
                              return 'Password ရိုက်ထည့်ပါ';
                            }
                            if (v.length < 6) {
                              return 'Password အနည်းဆုံး ၆ လုံး ရိုက်ထည့်ပါ';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.password),
                            label: Text('Password'),
                            labelStyle: TextStyle(color: NOMAL_COLOR),
                            enabledBorder: _getBorder(),
                            focusedBorder: _getBorder(),
                            suffixIcon: InkWell(
                              onTap: () {
                                _obsecure = !_obsecure;
                                setState(() {});
                              },
                              child:
                                  _obsecure
                                      ? Icon(Icons.visibility)
                                      : Icon(Icons.visibility_off),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(context, '/login');
                                  },
                                  child: Text(
                                    'Already in member!\nLogin Here!',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: NOMAL_COLOR,
                                      fontFamily: 'Title',
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 5),
                                Container(
                                  width: 100,
                                  height: 2,
                                  color: ACCENT_COLOR,
                                ),
                              ],
                            ),

                            TextButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  String json = jsonEncode({
                                    "name": _nameController.text,
                                    "email": _emailController.text,
                                    "phone": _phoneController.text,
                                    "password": _pwController.text,
                                  });
                                  ref
                                      .read(registerProvider(json).future)
                                      .then((value) {
                                        if (value) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text('Register sucess!'),
                                            ),
                                          );
                                          Navigator.pushNamed(
                                            context,
                                            '/login',
                                          );
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text('Register fail!'),
                                            ),
                                          );
                                        }
                                      })
                                      .catchError((e) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(content: Text('Error: $e')),
                                        );
                                      });
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Register Failed!')),
                                  );
                                }
                              },
                              style: TextButton.styleFrom(
                                backgroundColor: ACCENT_COLOR,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.lock,
                                    color: PRIMARY_COLOR,
                                    size: 18,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'Register',
                                    style: TextStyle(
                                      color: PRIMARY_COLOR,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18.0,
                                      fontFamily: 'Title',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  _getBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: NOMAL_COLOR, width: 0.5),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
  }
}
