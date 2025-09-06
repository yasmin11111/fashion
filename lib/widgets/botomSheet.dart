// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

Widget bottomShee(scrollController, name, price) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.all(Radius.circular(10)),
    ),
    // height: 150,
    width: double.infinity,
    child: ListView(
      controller: scrollController,
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Color(0xffECECEC),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Text(
                name,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              Gap(20),
              Row(
                children: [
                  Text(
                    "\$ " + price.toString(),
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  Spacer(),
                  Icon(Icons.favorite_border),
                  Text(
                    "345",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Gap(10),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffECECEC)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(children: [
                          Text(
                            "Select Color",
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w500),
                          ),
                          Gap(10),
                          Image.asset("assets/images/icons/Frame 39639.png")
                        ]),
                        VerticalDivider(
                          color: Color(0xffECECEC),
                          thickness: 1,
                        ),
                        // Spacer(),
                        Row(children: [
                          Text(
                            "Select Size",
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w500),
                          ),
                          Gap(10),
                          Image.asset("assets/images/icons/Frame 39639.png")
                        ])
                      ]),
                ),
              ),
              Gap(10),
              ElevatedButton(
                onPressed: () {},
                child: Text("Add to Bag",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.white)),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    minimumSize: Size(double.infinity, 60),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5))),
              ),
              Gap(10),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffECECEC)),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Image.asset(
                          "assets/images/icons/solar_delivery-linear.png"),
                      Gap(10),
                      Text(
                        "Free delivery",
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffECECEC)),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Image.asset(
                          "assets/images/icons/hugeicons_truck-return.png"),
                      Gap(10),
                      Text(
                        "Free return",
                        style: TextStyle(fontSize: 18),
                      ),
                      Spacer(),
                      Text("View return policy")
                    ],
                  ),
                ),
              ),
              Gap(10),
              Text("About product",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
              Gap(10),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffECECEC)),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Image.asset("assets/images/icons/Vector (5).png"),
                      Gap(10),
                      Text(
                        "Product details",
                        style: TextStyle(fontSize: 18),
                      ),
                      Spacer(),
                      Icon(Icons.keyboard_arrow_up_outlined, size: 25)
                    ],
                  ),
                ),
              ),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffECECEC)),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Image.asset(
                          "assets/images/icons/solar_hanger-2-linear.png"),
                      Gap(10),
                      Text(
                        "Brand",
                        style: TextStyle(fontSize: 18),
                      ),
                      Spacer(),
                      Icon(Icons.keyboard_arrow_up_outlined, size: 25)
                    ],
                  ),
                ),
              ),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffECECEC)),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Image.asset("assets/images/icons/Group.png"),
                      Gap(10),
                      Text(
                        "Size & Fit",
                        style: TextStyle(fontSize: 18),
                      ),
                      Spacer(),
                      Icon(Icons.keyboard_arrow_up_outlined, size: 25)
                    ],
                  ),
                ),
              ),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffECECEC)),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Image.asset("assets/images/icons/Vector (6).png"),
                      Gap(10),
                      Text(
                        "History",
                        style: TextStyle(fontSize: 18),
                      ),
                      Spacer(),
                      Icon(Icons.keyboard_arrow_up_outlined, size: 25)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
