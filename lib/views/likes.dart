import 'package:fashion/Global/list.dart';
import 'package:fashion/widgets/customAppBar.dart';
import 'package:flutter/material.dart';

class Likes extends StatefulWidget {
  @override
  State<Likes> createState() => _LikesState();
}

class _LikesState extends State<Likes> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: "Likes",
          suffixIcon: "assets/images/icons/Vector (4).png",
          prefixIcon: "assets/images/icons/arrow-left.png"),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.asset(favProducts[index].image),
            title: Text(favProducts[index].name),
            subtitle: Text("\$${favProducts[index].price}"),
            trailing: GestureDetector(
                onTap: () {
                  setState(() {
                    favProducts.removeAt(index);
                  });
                },
                child: Icon(Icons.delete)),
          );
        },
        itemCount: favProducts.length,
      ),
    );
  }
}
