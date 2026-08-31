// ignore_for_file: unused_import, file_names

import 'package:coffeeshop/Tile.dart';
import 'package:coffeeshop/Tile2.dart';
import 'package:coffeeshop/widgets.dart/BoldText.dart';
import 'package:coffeeshop/widgets.dart/LightText.dart';
import 'package:flutter/material.dart';
import 'package:coffeeshop/DetailPage.dart';
import 'package:coffeeshop/CartPage.dart';
import 'package:coffeeshop/PaymentPage.dart';

class PaymentPage extends StatefulWidget {
  final double totalPrice;

  const PaymentPage({super.key, required this.totalPrice});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  // ============================================================
  // SELECTED PAYMENT METHOD
  // ============================================================

  String selectedPayment = "Credit Card";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff090C10),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [
                // ======================================================
                // TOP BAR
                // ======================================================
                Row(
                  children: [
                    // Back button
                    Container(
                      height: 45,
                      width: 45,

                      decoration: BoxDecoration(
                        color: const Color(0xff1B222D),
                        borderRadius: BorderRadius.circular(13),
                      ),

                      child: IconButton(
                        padding: EdgeInsets.zero,

                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.white70,
                          size: 19,
                        ),
                      ),
                    ),

                    // Title
                    const Expanded(
                      child: Center(
                        child: Text(
                          "Payment",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    // Empty space
                    const SizedBox(width: 45),
                  ],
                ),

                const SizedBox(height: 25),

                // ======================================================
                // CREDIT CARD SECTION
                // ======================================================
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xffE58A45),
                      width: 2,
                    ),

                    borderRadius: BorderRadius.circular(28),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // Credit Card title
                      const Text(
                        "Credit Card",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ==================================================
                      // CARD
                      // ==================================================
                      Container(
                        height: 250,
                        width: double.infinity,

                        padding: const EdgeInsets.all(16),

                        decoration: BoxDecoration(
                          color: const Color(0xff1B222D),

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            // ==================================================
                            // CHIP + VISA
                            // ==================================================
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                // Chip
                                Container(
                                  height: 35,
                                  width: 42,

                                  decoration: BoxDecoration(
                                    color: const Color(0xffD97942),

                                    borderRadius: BorderRadius.circular(6),
                                  ),

                                  child: const Icon(
                                    Icons.credit_card,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),

                                // VISA
                                const Text(
                                  "VISA",

                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 38),

                            // ==================================================
                            // CARD NUMBER
                            // ==================================================
                            const FittedBox(
                              fit: BoxFit.scaleDown,

                              child: Text(
                                "6 8 7 7    3 5 7 3    6 3 4 5    0 6 0 8",

                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),

                            const Spacer(),

                            // ==================================================
                            // CARD HOLDER + EXPIRY
                            // ==================================================
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                // Card holder
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    const Text(
                                      "Card Holder Name",

                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 10,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    const Text(
                                      "Eman Zafar",

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),

                                // Expiry
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    const Text(
                                      "Expiry Date",

                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 10,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    const Text(
                                      "09/31",

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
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

                const SizedBox(height: 12),

                // ======================================================
                // WALLET
                // ======================================================
                _paymentMethod(
                  title: "Wallet",
                  icon: Icons.account_balance_wallet,
                  amount: widget.totalPrice,

                  isSelected: selectedPayment == "Wallet",

                  onTap: () {
                    setState(() {
                      selectedPayment = "Wallet";
                    });
                  },
                ),

                const SizedBox(height: 7),

                // ======================================================
                // GOOGLE PAY
                // ======================================================
                _paymentMethod(
                  title: "Google Pay",
                  icon: Icons.payment,

                  isSelected: selectedPayment == "Google Pay",

                  onTap: () {
                    setState(() {
                      selectedPayment = "Google Pay";
                    });
                  },
                ),

                const SizedBox(height: 7),

                // ======================================================
                // APPLE PAY
                // ======================================================
                _paymentMethod(
                  title: "Apple Pay",
                  icon: Icons.apple,

                  isSelected: selectedPayment == "Apple Pay",

                  onTap: () {
                    setState(() {
                      selectedPayment = "Apple Pay";
                    });
                  },
                ),

                const SizedBox(height: 7),

                // ======================================================
                // AMAZON PAY
                // ======================================================
                _paymentMethod(
                  title: "Amazon Pay",
                  icon: Icons.shopping_cart,

                  isSelected: selectedPayment == "Amazon Pay",

                  onTap: () {
                    setState(() {
                      selectedPayment = "Amazon Pay";
                    });
                  },
                ),

                const SizedBox(height: 25),

                // ======================================================
                // PRICE + PAY BUTTON
                // ======================================================
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    // ==================================================
                    // PRICE
                    // ==================================================
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "Price",

                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),

                        const SizedBox(height: 2),

                        Row(
                          children: [
                            const Text(
                              "\$",

                              style: TextStyle(
                                color: Color(0xffE58A45),
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              widget.totalPrice.toStringAsFixed(2),

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(width: 15),

                    // ==================================================
                    // PAY BUTTON
                    // ==================================================
                    Expanded(
                      child: SizedBox(
                        height: 52,

                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: const Color(0xff252A32),

                                content: Text(
                                  "Payment successful using "
                                  "$selectedPayment",

                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            );
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xffE57E3F),

                            elevation: 0,

                            padding: EdgeInsets.zero,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),

                          child: Text(
                            "Pay from $selectedPayment",

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================================================================
  // SMALL PAYMENT METHOD WIDGET
  // ================================================================

  Widget _paymentMethod({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    double? amount,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 52,
        width: double.infinity,

        padding: const EdgeInsets.symmetric(horizontal: 15),

        decoration: BoxDecoration(
          color: const Color(0xff171C24),

          borderRadius: BorderRadius.circular(25),

          border: Border.all(
            color: isSelected
                ? const Color(0xffE58A45)
                : const Color(0xff252A32),

            width: 1.5,
          ),
        ),

        child: Row(
          children: [
            // ==================================================
            // ICON
            // ==================================================
            Icon(icon, color: const Color(0xffE57E3F), size: 23),

            const SizedBox(width: 12),

            // ==================================================
            // NAME
            // ==================================================
            Expanded(
              child: Text(
                title,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // ==================================================
            // WALLET TOTAL
            // ==================================================
            if (amount != null)
              Text(
                "\$${amount.toStringAsFixed(2)}",

                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
          ],
        ),
      ),
    );
  }
}
