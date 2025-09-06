// ignore_for_file: prefer_const_constructors, sort_child_properties_last, prefer_const_literals_to_create_immutables

import 'package:fashion/Global/list.dart';
import 'package:fashion/models/category.dart';
import 'package:fashion/views/Productdetalisscreen.dart';
import 'package:fashion/views/CategoriesScreenn.dart';
import 'package:fashion/views/likes.dart';
import 'package:fashion/widgets/customAppBar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:video_player/video_player.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});
  static String ID = "home";

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  late VideoPlayerController _controller;
  List<CategoryModel> categories = [
    CategoryModel(
        name: "Women", image: "assets/images/categories/image (1).png"),
    CategoryModel(name: "Men", image: "assets/images/categories/image (2).png"),
    CategoryModel(
        name: "Kids", image: "assets/images/categories/image (3).png"),
    CategoryModel(
        name: "Deals", image: "assets/images/categories/image (4).png"),
  ];
  initState() {
    super.initState();
    _controller = VideoPlayerController.asset("assets/video/video.mp4")
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {
          _controller.play();
          _controller.setLooping(true);
        });
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: "Runway",
          prefixIcon: "assets/images/icons/bar-chart-2.png",
          suffixIcon: "assets/images/icons/solar_bell-line-duotone.png"),
      body: Stack(
        children: [
          AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(
              _controller,
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(10),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Categories",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w500),
                      ),
                    ),
                    Row(
                      children: List.generate(
                        categories.length,
                        (index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(
                                    context, CategoriesScreen.ID);
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    categories[index].image,
                                    width: 80,
                                  ),
                                  Gap(10),
                                  Text(
                                    categories[index].name,
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    BottomNavigationBar(
                      onTap: (index) {
                        if (index == 1) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Likes()));
                        }
                      },
                      currentIndex: 0,
                      type: BottomNavigationBarType.fixed,
                      backgroundColor: Colors.white,
                      elevation: 0,
                      selectedItemColor: Colors.black,
                      unselectedItemColor: Colors.grey,
                      items: [
                        BottomNavigationBarItem(
                            icon: Icon(Icons.home), label: "Home"),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.favorite), label: "Likes"),
                        BottomNavigationBarItem(
                            icon: Badge(
                                label: Text(
                                  "0",
                                  style: TextStyle(color: Colors.white),
                                ),
                                child: Icon(Icons.shopping_bag)),
                            label: "Bag"),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.person), label: "Profile"),
                      ],
                    ),
                  ],
                ),
              ),
              height: 240,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
