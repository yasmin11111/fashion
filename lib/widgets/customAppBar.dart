// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, must_be_immutable

import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(77);
  String title;
  String suffixIcon;
  String prefixIcon;
  CustomAppBar(
      {required this.title,
      required this.suffixIcon,
      required this.prefixIcon});

  @override
  Widget build(BuildContext context) {
    return AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        leading: SizedBox.shrink(),
        leadingWidth: 0.0,
        centerTitle: true,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  prefixIcon,
                  width: 24,
                ),
              ),
            ),
            Text(
              title,
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                suffixIcon,
                width: 24,
              ),
            ),
          ],
        ));
  }
}
