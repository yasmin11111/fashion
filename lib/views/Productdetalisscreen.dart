// ignore_for_file: prefer_const_constructors

import 'package:fashion/models/product_model.dart';
import 'package:fashion/views/Productdetalisscreen.dart';
import 'package:fashion/widgets/botomSheet.dart';
import 'package:fashion/widgets/customAppBar.dart';
import 'package:fashion/widgets/filter_products.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Productdetalisscreen extends StatefulWidget {
  String? name;
  String? image;
  String? price;
  Productdetalisscreen({this.name, this.image, this.price});
  String ID = "Productdetalisscreen";

  @override
  State<Productdetalisscreen> createState() => _ProductdetalisscreenState();
}

class _ProductdetalisscreenState extends State<Productdetalisscreen> {
  @override
  void initState() {
    super.initState();

    // نفتح الـ BottomSheet أول ما الصفحة تفتح
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showProductBottomSheet();
    });
  }

  void _showProductBottomSheet() {
    showModalBottomSheet(
      context: context,
      barrierColor: Colors.transparent,
      isScrollControlled: true, // يخليها تاخد ارتفاع كبير
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      // ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.15,
        minChildSize: 0.1,
        maxChildSize: 0.8,
        expand: false,
        builder: (BuildContext context, ScrollController scrollController) {
          return bottomShee(
            scrollController,
            widget.name,
            widget.price,
          );
        },
      ),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        prefixIcon: "assets/images/icons/arrow-left.png",
        title: "Men",
        suffixIcon: "assets/images/icons/Vector (4).png",
      ),
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            filter_products(),
            Stack(
              children: [
                Image.asset(
                  widget.image.toString(),
                  height: 600,
                  fit: BoxFit.cover,
                  // width: double.infinity,
                ),
                Positioned(
                  bottom: 2,
                  right: 10,
                  left: 10,
                  child: Center(
                    child: Image.asset(
                      width: 200,
                      "assets/images/models/Ellipse 2 (3).png",
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
