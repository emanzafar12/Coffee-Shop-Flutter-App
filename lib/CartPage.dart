// ignore_for_file: unused_import, non_constant_identifier_names

import 'package:coffeeshop/Tile.dart';
import 'package:coffeeshop/Tile2.dart';
import 'package:coffeeshop/widgets.dart/BoldText.dart';
import 'package:coffeeshop/widgets.dart/LightText.dart';
import 'package:flutter/material.dart';
import 'package:coffeeshop/DetailPage.dart';
import 'package:coffeeshop/HomePage.dart';
import 'package:coffeeshop/CartPage.dart';
import 'package:coffeeshop/PaymentPage.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // ============================================================
  // QUANTITY VALUES
  // ============================================================

  int smallQuantity = 1;
  int mediumQuantity = 1;
  int largeQuantity = 1;

  int secondQuantity = 1;
  int robustaQuantity = 1;

  double getTotalPrice() {
    double total = 0;

    total += 4.20 * smallQuantity;
    total += 4.20 * mediumQuantity;
    total += 4.20 * largeQuantity;
    total += 6.20 * secondQuantity;
    total += 6.20 * robustaQuantity;

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff090C10),

      body: SafeArea(
        child: Column(
          children: [
            // ======================================================
            // TOP BAR
            // ======================================================
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  // MENU BUTTON
                  Container(
                    height: 42,
                    width: 42,

                    decoration: BoxDecoration(
                      color: const Color(0xff171C24),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: const Icon(
                      Icons.apps,
                      color: Colors.white54,
                      size: 23,
                    ),
                  ),

                  // CART TITLE
                  const Text(
                    "Cart",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // PROFILE IMAGE
                  Container(
                    height: 40,
                    width: 40,

                    decoration: BoxDecoration(
                      color: const Color(0xff171C24),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),

                      child: Image.asset(
                        "assets/person.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ======================================================
            // CART ITEMS
            // ======================================================
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 15),

                child: Column(
                  children: [
                    // FIRST COFFEE
                    _firstCoffee(),

                    const SizedBox(height: 15),

                    // SECOND COFFEE
                    _secondCoffee(),

                    const SizedBox(height: 15),

                    // ROBUSTA BEANS
                    _robustaCoffee(),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // ======================================================
            // TOTAL PRICE + PAY
            // ======================================================
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 3, 20, 15),

              child: Row(
                children: [
                  // TOTAL PRICE
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        "Total Price",
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),

                      const SizedBox(height: 5),

                      Row(
                        children: [
                          const Text(
                            "\$",
                            style: TextStyle(
                              color: Color(0xffE58A45),
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(width: 3),

                          Text(
                            getTotalPrice().toStringAsFixed(2),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(width: 20),

                  // PAY BUTTON
                  Expanded(
                    child: SizedBox(
                      height: 55,

                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  PaymentPage(totalPrice: getTotalPrice()),
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffE57E3F),

                          foregroundColor: Colors.white,

                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        child: const Text(
                          "Pay",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ======================================================
            // BOTTOM NAVIGATION
            // ======================================================
            Padding(
              padding: const EdgeInsets.fromLTRB(30, 3, 30, 15),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  // ==================================================
                  // HOME BUTTON
                  // ==================================================
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    },

                    child: const Icon(
                      Icons.home,
                      color: Colors.white30,
                      size: 26,
                    ),
                  ),

                  // ==================================================
                  // CART BUTTON
                  // ==================================================
                  const Icon(
                    Icons.shopping_bag,
                    color: Color(0xffE57E3F),
                    size: 26,
                  ),

                  // ==================================================
                  // FAVORITE BUTTON
                  // ==================================================
                  const Icon(Icons.favorite, color: Colors.white30, size: 26),

                  // ==================================================
                  // NOTIFICATION BUTTON
                  // ==================================================
                  const Icon(
                    Icons.notifications,
                    color: Colors.white30,
                    size: 26,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==============================================================
  // FIRST COFFEE CARD
  // ==============================================================

  Widget _firstCoffee() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: const Color(0xff171C24),
        borderRadius: BorderRadius.circular(25),
      ),

      child: Column(
        children: [
          // IMAGE + NAME
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(16),

                child: Image.asset(
                  "assets/coffee.jpg",
                  height: 125,
                  width: 125,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 15),

              // INFORMATION
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Cappuccino",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      "With Steamed Milk",
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),

                    const SizedBox(height: 15),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xff111720),
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: const Text(
                        "Medium Roasted",
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // SMALL
          _sizeRow(
            size: "S",
            price: "4.20",
            quantity: smallQuantity,

            onMinus: () {
              if (smallQuantity > 1) {
                setState(() {
                  smallQuantity--;
                });
              }
            },

            onPlus: () {
              setState(() {
                smallQuantity++;
              });
            },
          ),

          const SizedBox(height: 8),

          // MEDIUM
          _sizeRow(
            size: "M",
            price: "4.20",
            quantity: mediumQuantity,

            onMinus: () {
              if (mediumQuantity > 1) {
                setState(() {
                  mediumQuantity--;
                });
              }
            },

            onPlus: () {
              setState(() {
                mediumQuantity++;
              });
            },
          ),

          const SizedBox(height: 8),

          // LARGE
          _sizeRow(
            size: "L",
            price: "4.20",
            quantity: largeQuantity,

            onMinus: () {
              if (largeQuantity > 1) {
                setState(() {
                  largeQuantity--;
                });
              }
            },

            onPlus: () {
              setState(() {
                largeQuantity++;
              });
            },
          ),
        ],
      ),
    );
  }

  // ==============================================================
  // SECOND COFFEE CARD
  // ==============================================================

  Widget _secondCoffee() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: const Color(0xff171C24),
        borderRadius: BorderRadius.circular(25),
      ),

      child: Row(
        children: [
          // IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(16),

            child: Image.asset(
              "assets/coffeecup.png",
              height: 125,
              width: 150,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 15),

          // INFORMATION
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "Cappuccino",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),

                const SizedBox(height: 5),

                const Text(
                  "With Steamed Milk",
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xff111720),
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: const Text(
                        "M",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    const Text(
                      "\$ 6.20",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                _smallQuantityRow(
                  quantity: secondQuantity,

                  onMinus: () {
                    if (secondQuantity > 1) {
                      setState(() {
                        secondQuantity--;
                      });
                    }
                  },

                  onPlus: () {
                    setState(() {
                      secondQuantity++;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==============================================================
  // ROBUSTA COFFEE CARD
  // ==============================================================

  Widget _robustaCoffee() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: const Color(0xff171C24),
        borderRadius: BorderRadius.circular(25),
      ),

      child: Row(
        children: [
          // IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(16),

            child: Image.asset(
              "assets/coffeeBeans.png",
              height: 125,
              width: 150,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "Robusta Beans",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),

                const SizedBox(height: 5),

                const Text(
                  "From Africa",
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xff111720),
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: const Text(
                        "250gm",
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Text(
                      "\$ 6.20",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                _smallQuantityRow(
                  quantity: robustaQuantity,

                  onMinus: () {
                    if (robustaQuantity > 1) {
                      setState(() {
                        robustaQuantity--;
                      });
                    }
                  },

                  onPlus: () {
                    setState(() {
                      robustaQuantity++;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==============================================================
  // SIZE ROW
  // ==============================================================

  Widget _sizeRow({
    required String size,
    required String price,
    required int quantity,
    required VoidCallback onMinus,
    required VoidCallback onPlus,
  }) {
    return Row(
      children: [
        // SIZE
        Container(
          height: 45,
          width: 90,

          decoration: BoxDecoration(
            color: const Color(0xff0D1117),
            borderRadius: BorderRadius.circular(14),
          ),

          child: Center(
            child: Text(
              size,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        // PRICE
        Expanded(
          child: Row(
            children: [
              const Text(
                "\$",

                style: TextStyle(
                  color: Color(0xffE58A45),
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 3),

              Text(
                price,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // MINUS
        _quantityButton(icon: Icons.remove, onTap: onMinus),

        const SizedBox(width: 8),

        // QUANTITY
        Container(
          height: 42,
          width: 60,

          decoration: BoxDecoration(
            color: const Color(0xff0D1117),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xffE58A45), width: 1.3),
          ),

          child: Center(
            child: Text(
              quantity.toString(),

              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        // PLUS
        _quantityButton(icon: Icons.add, onTap: onPlus),
      ],
    );
  }

  // ==============================================================
  // SMALL QUANTITY ROW
  // ==============================================================

  Widget _smallQuantityRow({
    required int quantity,
    required VoidCallback onMinus,
    required VoidCallback onPlus,
  }) {
    return Row(
      children: [
        _quantityButton(icon: Icons.remove, onTap: onMinus),

        const SizedBox(width: 8),

        Container(
          height: 42,
          width: 60,

          decoration: BoxDecoration(
            color: const Color(0xff0D1117),
            borderRadius: BorderRadius.circular(10),

            border: Border.all(color: const Color(0xffE58A45), width: 1.3),
          ),

          child: Center(
            child: Text(
              quantity.toString(),

              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        _quantityButton(icon: Icons.add, onTap: onPlus),
      ],
    );
  }

  // ==============================================================
  // PLUS / MINUS BUTTON
  // ==============================================================

  Widget _quantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 42,
        width: 42,

        decoration: BoxDecoration(
          color: const Color(0xffE57E3F),
          borderRadius: BorderRadius.circular(10),
        ),

        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}
