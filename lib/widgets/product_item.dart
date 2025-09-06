import 'package:fashion/Global/list.dart';
import 'package:fashion/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class product_item_wid extends StatefulWidget {
  String image;
  String price;
  String name;
  Function()? onTap;
  product_item_wid(
      {required this.image,
      required this.price,
      required this.name,
      required this.onTap});

  @override
  State<product_item_wid> createState() => _product_item_widState();
}

class _product_item_widState extends State<product_item_wid> {
  bool flag = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 175,
            height: 255,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color(0xffECECEC),
            ),
            child: Stack(
              children: [
                Center(child: Image.asset(widget.image)),
                Positioned(
                  bottom: 2,
                  right: 10,
                  left: 10,
                  child: Center(
                    child: Image.asset(
                      "assets/images/models/Ellipse 2 (3).png",
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gap(8),
          Text(
            widget.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Row(
            children: [
              Text(
                "\$ ${widget.price}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
              Spacer(),
              GestureDetector(
                  onTap: () {
                    setState(() {
                      flag = !flag;
                    });
                  },
                  child: flag
                      ? Icon(
                          Icons.favorite,
                          color: Colors.red,
                        )
                      : Icon(Icons.favorite_border))
            ],
          ),
        ],
      ),
    );
  }
}
