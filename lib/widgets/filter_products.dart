// ignore_for_file: prefer_const_constructors, camel_case_types

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class filter_products extends StatelessWidget {
  const filter_products({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(border: Border.all(color: Color(0xffECECEC))),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Text(
              "Sort By",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            Gap(10),
            Image.asset("assets/images/icons/Frame 39639.png"),
            Spacer(),
            Image.asset("assets/images/icons/lucide_settings-2.png"),
            Gap(10),
            Text(
              "Filter",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            Gap(10),
            Image.asset(
              "assets/images/icons/ion_grid-outline.png",
              color: Colors.black,
            ),
            Gap(10),
            Image.asset(
                "assets/images/icons/solar_users-group-rounded-bold.png"),
          ],
        ),
      ),
    );
  }
}
