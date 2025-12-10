import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import '../data/cart_data.dart';

class DetailMenuPage extends StatelessWidget {
  final MenuModel menu;

  const DetailMenuPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(menu.name),
      ),

      body: Stack(
        children: [
          // BACKGROUND GRADIENT
          Container(
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF5D4037),
                  Color(0xFF3E2723),
                ],
                begin: Alignment.topCenter,
                end: Alignment.center,
              ),
            ),
          ),

          // CONTENT
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 100),

                // ===== HERO ANIMATION IMAGE =====
                Hero(
                  tag: menu.name,
                  child: Center(
                    child: Container(
                      height: 180,
                      width: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                        image: DecorationImage(
                          image: AssetImage(menu.image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ===== FLOATING CARD =====
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // NAME & PRICE
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            menu.name,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Rp ${menu.price}",
                            style: const TextStyle(
                              fontSize: 26,
                              color: Colors.brown,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      // DESCRIPTION
                      Text(
                        menu.description,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 25),

                      Divider(color: Colors.brown.shade100),

                      const SizedBox(height: 25),

                      // BARISTA NOTE
                      const Text(
                        "Catatan Barista:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Minuman ini terbaik disajikan hangat.\n"
                        "Untuk rasa lebih creamy, pilih extra foam.",
                        style: TextStyle(fontSize: 15, height: 1.5),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),

                const SizedBox(height: 120),
              ],
            ),
          ),
        ],
      ),

      // ===== BOTTOM ADD BUTTON =====
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, -2),
            ),
          ],
        ),

        child: SizedBox(
          height: 55,
          child: ElevatedButton(
            onPressed: () {
              final existingItem = cartItems
                  .where((item) => item.menu.name == menu.name)
                  .toList();

              if (existingItem.isNotEmpty) {
                existingItem.first.quantity++;
              } else {
                cartItems.add(CartItem(menu: menu, quantity: 1));
              }

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Ditambahkan ke keranjang!")),
              );
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.brown.shade700,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
            ),

            child: const Text(
              "Tambah ke Keranjang",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
