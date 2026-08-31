import 'package:coffeeshop/widgets.dart/BoldText.dart';
import 'package:coffeeshop/widgets.dart/LightText.dart';
import 'package:flutter/material.dart';

class Tile extends StatelessWidget {
  Tile({super.key});

  List Names = ["Cappuccino", "Espresso", "Latte", "Flat White"];

  // Different image for each coffee
  List Images = [
    "assets/cappuccino.png",
    "assets/espresso.png",
    "assets/Latte.png",
    "assets/Flat White.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 220,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: Names.length,

        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(right: 20),

            height: 230,
            width: 130,

            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),

            child: Stack(
              children: [
                // ================= IMAGE =================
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

                            // DIFFERENT IMAGE
                            image: AssetImage(Images[index]),
                          ),

                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      // ================= RATING =================
                      Container(
                        margin: const EdgeInsets.only(left: 70),

                        height: 20,
                        width: 50,

                        decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 59, 51, 51),

                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(20),
                            bottomLeft: Radius.circular(20),
                          ),
                        ),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.orange,
                              size: 13,
                            ),

                            BoldText(text: "4.5", size: 12),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // ================= NAME + PRICE =================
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
                            // PRICE
                            Row(
                              children: [
                                BoldText(text: "\$", color: Colors.orange),

                                const SizedBox(width: 3),

                                BoldText(text: "4.20"),
                              ],
                            ),

                            // ADD BUTTON
                            Container(
                              width: 30,
                              height: 30,

                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(10),
                              ),

                              child: const Icon(Icons.add),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
