// ignore_for_file: non_constant_identifier_names, must_be_immutable, sort_child_properties_last, unused_import, file_names

import 'package:coffeeshop/widgets.dart/BoldText.dart';
import 'package:coffeeshop/widgets.dart/LightText.dart';
import 'package:flutter/material.dart';

class Tile2 extends StatelessWidget {
  Tile2({super.key});
  List Names = ["Cappuccino", "Espresso", "Latte", "Flat Wllio"];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: Names.length,
        itemBuilder: (context, index) {
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: 20),
              height: 230,
              width: 130,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 15, top: 13),
                    child: Stack(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 170,
                              width: 160,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: AssetImage('assets/coffeecup.png'),
                                ),
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                BoldText(
                                  text: "5 Coffee Beans You\nMust Try !",
                                  size: 16,
                                ),
                                SizedBox(height: 20),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    LightText(
                                      text:
                                          "We have the best coffee \nall over the world",
                                      size: 13,
                                    ),
                                    SizedBox(height: 30),

                                    Padding(
                                      padding: const EdgeInsets.only(right: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              BoldText(
                                                size: 25,
                                                text: "\$",
                                                color: Colors.orange,
                                              ),
                                              SizedBox(width: 3),
                                              BoldText(size: 25, text: "5.70"),
                                            ],
                                          ),
                                          SizedBox(width: 30),

                                          Container(
                                            child: Icon(Icons.add),
                                            width: 45,
                                            height: 45,
                                            decoration: BoxDecoration(
                                              color: Colors.orange,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
