import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/dummy_menu.dart';
import 'detail_menu_page.dart';
import 'profile_page.dart';
import 'cart_page.dart';
import '../services/auth_service.dart';
import 'login_page.dart';
import '../theme/theme_provider.dart'; // pastikan ada

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor:
          theme.isDark ? const Color(0xFF2C1E1A) : const Color(0xFFF4EFE8),

      appBar: AppBar(
        backgroundColor: Colors.brown,
        elevation: 4,
        shadowColor: Colors.brown.withOpacity(0.4),
        foregroundColor: Colors.white,
        title: const Text(
          "Café Menu",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        actions: [

          // =============== DARK MODE BUTTON ===============
          _iconButton(
            icon: theme.isDark ? Icons.light_mode : Icons.dark_mode,
            onTap: () => theme.toggleTheme(),
          ),

          // =============== PROFILE ===============
          _iconButton(
            icon: Icons.person,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
          ),

          // =============== CART ===============
          _iconButton(
            icon: Icons.shopping_cart,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
          ),

          // =============== LOGOUT ===============
          _iconButton(
            icon: Icons.logout,
            onTap: () async {
              await AuthService().logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),
          const SizedBox(width: 10),
        ],
      ),

      // =============== LIST MENU ===============
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyMenu.length,
        itemBuilder: (context, index) {
          final menu = dummyMenu[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailMenuPage(menu: menu)),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: theme.isDark ? const Color(0xFF3E2723) : Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color:
                        theme.isDark ? Colors.black54 : Colors.brown.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // IMAGE
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(18),
                      bottomLeft: Radius.circular(18),
                    ),
                    child: Image.asset(
                      menu.image,
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 15),

                  // NAME & PRICE
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            menu.name,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: theme.isDark ? Colors.white : Colors.brown,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Rp ${menu.price}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color:
                                  theme.isDark ? Colors.white70 : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ICON BUTTON MODERN
  Widget _iconButton({required IconData icon, required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}
