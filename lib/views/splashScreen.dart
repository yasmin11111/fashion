// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:fashion/views/homeScreen.dart';
import 'package:fashion/widgets/animatedLine.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});
  static String ID = "SplashScreen";

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    Future.delayed(Duration(milliseconds: 1500), () {
      Navigator.pushReplacementNamed(context, Homescreen.ID);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              "assets/Logo/Runway.png",
            ),
          ),
          Gap(10),
          AnimationLine(),
        ],
      ),
    );
  }
}
