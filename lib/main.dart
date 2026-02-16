import 'package:ecommerceapp/cartpage.dart';
import 'package:ecommerceapp/navbar/navbar.dart';
import 'package:ecommerceapp/homescreen.dart';
import 'package:ecommerceapp/viewpage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:BottomNav(),
    );
  }
}
