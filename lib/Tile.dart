// ignore_for_file: non_constant_identifier_names, must_be_immutable, sort_child_properties_last, unused_import, file_names

import 'package:coffeeshop/widgets.dart/BoldText.dart';
import 'package:coffeeshop/widgets.dart/LightText.dart';
import 'package:flutter/material.dart';

class Tile extends StatelessWidget {
  Tile({super.key});
  List Names = ["Cappuccino", "Espresso", "Latte", "Flat Wllio"];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: Names.length,
        itemBuilder: (context, index) {
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(right: 20),
              height: 230,
              width: 130,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Stack(
                      children: [
                        Container(
                          height: 140,
                          width: 140,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage('assets/coffeecup.png'),
                            ),
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.star, color: Colors.orange, size: 13),
                              BoldText(text: "4.5", size: 12),
                            ],
                          ),
                          margin: EdgeInsets.only(left: 70),
                          height: 20,
                          width: 50,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 59, 51, 51),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 150, left: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        BoldText(text: Names[index], size: 17),
                        LightText(text: "With Oat Milk", size: 10),

                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  BoldText(text: "\$", color: Colors.orange),
                                  SizedBox(width: 3),
                                  BoldText(text: "4.20"),
                                ],
                              ),

                              Container(
                                child: Icon(Icons.add),
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ],
                          ),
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
