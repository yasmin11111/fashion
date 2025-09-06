// ignore_for_file: prefer_const_constructors

import 'package:fashion/views/Productdetalisscreen.dart';
import 'package:fashion/views/homeScreen.dart';
import 'package:fashion/views/CategoriesScreenn.dart';
import 'package:fashion/views/splashScreen.dart';
import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(FashionApp());
}

class FashionApp extends StatelessWidget {
  const FashionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
        ),
        debugShowCheckedModeBanner: false,
        routes: <String, WidgetBuilder>{
          Homescreen.ID: (context) => Homescreen(),
          CategoriesScreen.ID: (context) => CategoriesScreen(),
          Splashscreen.ID: (context) => Splashscreen(),
          Productdetalisscreen().ID: (context) => Productdetalisscreen(),
        },
        initialRoute: Splashscreen.ID,
      ),
    );
  }
}
