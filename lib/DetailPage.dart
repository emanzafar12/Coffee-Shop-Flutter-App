import 'package:flutter/material.dart';
import 'package:coffeeshop/CartPage.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  // ============================================================
  // SELECTED SIZE
  // ============================================================

  int selectedSize = 0;

  // ============================================================
  // FAVORITE
  // ============================================================

  bool isFavorite = false;

  // ============================================================
  // COFFEE SIZES
  // ============================================================

  final List<String> sizes = ["250gm", "500gm", "1000gm"];

  // ============================================================
  // PRICES
  // ============================================================

  final List<String> prices = ["10.50", "18.50", "32.00"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff090C10),

      body: SafeArea(
        child: Column(
          children: [
            // ========================================================
            // TOP IMAGE SECTION
            // ========================================================
            Expanded(
              flex: 6,

              child: Stack(
                children: [
                  // ==================================================
                  // COFFEE BEANS IMAGE
                  // ==================================================
                  Positioned.fill(
                    child: Image.asset(
                      "assets/coffeeBeans.png",
                      fit: BoxFit.cover,
                    ),
                  ),

                  // ==================================================
                  // DARK GRADIENT
                  // ==================================================
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,

                          stops: const [0.0, 0.55, 1.0],

                          colors: [
                            Colors.black.withOpacity(0.10),
                            Colors.transparent,
                            Colors.black.withOpacity(0.90),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // BACK BUTTON - SMALL
                  // ==================================================
                  Positioned(
                    top: 15,
                    left: 15,

                    child: Container(
                      height: 42,
                      width: 42,

                      decoration: BoxDecoration(
                        color: const Color(0xff1B222D),
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: IconButton(
                        padding: EdgeInsets.zero,

                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.white70,
                          size: 18,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // FAVORITE BUTTON - SMALL
                  // ==================================================
                  Positioned(
                    top: 15,
                    right: 15,

                    child: Container(
                      height: 42,
                      width: 42,

                      decoration: BoxDecoration(
                        color: const Color(0xff1B222D),
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: IconButton(
                        padding: EdgeInsets.zero,

                        onPressed: () {
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                        },

                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,

                          color: isFavorite ? Colors.red : Colors.white70,

                          size: 21,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // COFFEE INFORMATION
                  // ==================================================
                  Positioned(
                    left: 25,
                    right: 25,
                    bottom: 18,

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,

                      children: [
                        // ============================================
                        // LEFT SIDE
                        // ============================================
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              // Coffee name
                              const Text(
                                "Robusta Beans",

                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 3),

                              // Location
                              const Text(
                                "From Africa",

                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 13,
                                ),
                              ),

                              const SizedBox(height: 18),

                              // Rating
                              Row(
                                children: const [
                                  Icon(
                                    Icons.star,
                                    color: Color(0xffE58A45),
                                    size: 21,
                                  ),

                                  SizedBox(width: 5),

                                  Text(
                                    "4.5",

                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(width: 5),

                                  Text(
                                    "(6,879)",

                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // ============================================
                        // RIGHT SIDE
                        // ============================================
                        Column(
                          children: [
                            // Bean + Africa
                            Row(
                              children: [
                                _informationBox(
                                  icon: Icons.coffee,
                                  text: "Bean",
                                ),

                                const SizedBox(width: 7),

                                _informationBox(
                                  icon: Icons.location_on,
                                  text: "Africa",
                                ),
                              ],
                            ),

                            const SizedBox(height: 7),

                            // Medium Roasted
                            Container(
                              height: 45,
                              width: 145,

                              decoration: BoxDecoration(
                                color: const Color(0xff1B222D),

                                borderRadius: BorderRadius.circular(11),
                              ),

                              child: const Center(
                                child: Text(
                                  "Medium Roasted",

                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ========================================================
            // BOTTOM CONTENT
            // ========================================================
            Expanded(
              flex: 4,

              child: Container(
                width: double.infinity,

                color: const Color(0xff090C10),

                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 15),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // =================================================
                      // DESCRIPTION TITLE
                      // =================================================
                      const Text(
                        "Description",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // =================================================
                      // DESCRIPTION
                      // =================================================
                      const Text(
                        "Arabica beans are by far the most popular "
                        "type of coffee beans, making up about 60% "
                        "of the world's coffee. These tasty beans "
                        "originated many centuries ago in the highlands "
                        "of Ethiopia, and may even be the first coffee "
                        "beans ever consumed!",

                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.45,
                        ),
                      ),

                      const SizedBox(height: 17),

                      // =================================================
                      // SIZE TITLE
                      // =================================================
                      const Text(
                        "Size",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 9),

                      // =================================================
                      // SIZE BUTTONS
                      // =================================================
                      Row(
                        children: List.generate(sizes.length, (index) {
                          return Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedSize = index;
                                });
                              },

                              child: Container(
                                height: 48,

                                margin: EdgeInsets.only(
                                  right: index == sizes.length - 1 ? 0 : 8,
                                ),

                                decoration: BoxDecoration(
                                  color: const Color(0xff111720),

                                  borderRadius: BorderRadius.circular(11),

                                  border: Border.all(
                                    color: selectedSize == index
                                        ? const Color(0xffE58A45)
                                        : Colors.transparent,

                                    width: 1.5,
                                  ),
                                ),

                                child: Center(
                                  child: Text(
                                    sizes[index],

                                    style: TextStyle(
                                      color: selectedSize == index
                                          ? const Color(0xffE58A45)
                                          : Colors.white70,

                                      fontSize: 13,

                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 20),

                      // =================================================
                      // PRICE + ADD TO CART
                      // =================================================
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,

                        children: [
                          // =============================================
                          // PRICE
                          // =============================================
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Text(
                                "Price",

                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 11,
                                ),
                              ),

                              const SizedBox(height: 2),

                              Row(
                                children: [
                                  const Text(
                                    "\$",

                                    style: TextStyle(
                                      color: Color(0xffE58A45),

                                      fontSize: 20,

                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(width: 2),

                                  Text(
                                    prices[selectedSize],

                                    style: const TextStyle(
                                      color: Colors.white,

                                      fontSize: 20,

                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(width: 15),

                          // =============================================
                          // SMALL ADD TO CART BUTTON
                          // =============================================
                          Expanded(
                            child: SizedBox(
                              height: 50,

                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,

                                    MaterialPageRoute(
                                      builder: (context) => const CartPage(),
                                    ),
                                  );
                                },

                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xffE57E3F),

                                  foregroundColor: Colors.white,

                                  elevation: 0,

                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                ),

                                child: const Text(
                                  "Add to Cart",

                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================================================================
  // SMALL INFORMATION BOX
  // ================================================================

  Widget _informationBox({required IconData icon, required String text}) {
    return Container(
      height: 65,
      width: 65,

      decoration: BoxDecoration(
        color: const Color(0xff1B222D),

        borderRadius: BorderRadius.circular(11),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(icon, color: const Color(0xffE58A45), size: 20),

          const SizedBox(height: 4),

          Text(
            text,

            style: const TextStyle(color: Colors.white70, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
