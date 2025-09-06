// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, use_key_in_widget_constructors, must_be_immutable, dead_code, unused_label

import 'package:fashion/Global/list.dart';
import 'package:fashion/models/product_model.dart';
import 'package:fashion/views/productDetalisScreen.dart';
import 'package:fashion/widgets/customAppBar.dart';
import 'package:fashion/widgets/filter_products.dart';
import 'package:fashion/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CategoriesScreen extends StatefulWidget {
  static String ID = "CategoriesScreen";

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  bool flag = false;
  List<ProductModel> products = [
    ProductModel(
        image:
            "assets/images/models/af315f8da9b6019bdfef2a98a6124dd2266376c7.png",
        price: "30",
        name: "Top man black with Trous"),
    ProductModel(
        image: "assets/images/models/image 1.png",
        price: "30",
        name: "Top man black"),
    ProductModel(
        image: "assets/images/models/image 2.png",
        price: "30",
        name: "Deep gray essential regul"),
    ProductModel(
        image: "assets/images/models/image 4 (1).png",
        price: "30",
        name: "Gray coat and white T-sh"),
    ProductModel(
        image: "assets/images/models/image 6.png",
        price: "30",
        name: "Lightweight Men's Puffer Jacket"),
  ];

  void addProduct(ProductModel product) {
    if (!favProducts.contains(product)) {
      setState(() {
        favProducts.add(product);
      });
    } else {
      setState(() {
        favProducts.remove(product);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          prefixIcon: "assets/images/icons/arrow-left.png",
          title: "Men",
          suffixIcon: "assets/images/icons/Vector (4).png",
        ),
        body: Column(
          children: [
            filter_products(),
            Gap(15),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                    physics: BouncingScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 5,
                        childAspectRatio: 1 / 1.9),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final item = products[index];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 175,
                            height: 255,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Color(0xffECECEC),
                            ),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            Productdetalisscreen(
                                              image: item.image,
                                              name: item.name,
                                              price: item.price,
                                            )));
                              },
                              child: Stack(
                                children: [
                                  Center(child: Image.asset(item.image)),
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
                          ),
                          Gap(8),
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                          Row(
                            children: [
                              Text(
                                "\$ ${item.price}",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w800),
                              ),
                              Spacer(),
                              GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      flag = !flag;
                                    });
                                    addProduct(item);
                                  },
                                  child: favProducts.contains(item)
                                      ? Icon(
                                          Icons.favorite,
                                          color: Colors.red,
                                        )
                                      : Icon(Icons.favorite_border))
                            ],
                          ),
                        ],
                      );
                    }),
              ),
            )
          ],
        ));
  }
}
