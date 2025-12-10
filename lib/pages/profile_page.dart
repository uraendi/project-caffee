import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../pages/login_page.dart';
import '../theme/theme_provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final user = AuthService().currentUser;

    final name = user?.displayName ?? "Pengguna";
    final email = user?.email ?? "Tidak ada email";

    return Scaffold(
      backgroundColor:
          theme.isDark ? const Color(0xFF2C1E1A) : const Color(0xFFF6F2EF),

      appBar: AppBar(
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        title: const Text("Profile"),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 25),

            // FOTO PROFILE
            Center(
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Colors.brown.shade200,
                backgroundImage: const AssetImage("assets/default.png"),
              ),
            ),

            const SizedBox(height: 15),

            // NAME
            Text(
              name,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: theme.isDark ? Colors.white : Colors.black,
              ),
            ),

            const SizedBox(height: 5),

            // EMAIL
            Text(
              email,
              style: TextStyle(
                fontSize: 16,
                color: theme.isDark ? Colors.white70 : Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 25),

            // MENU LIST
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _menuTile(Icons.receipt_long, "Pesanan Saya", theme),
                  _menuTile(Icons.settings, "Pengaturan", theme),

                  // =============== DARK MODE SWITCH ===============
                  _darkModeTile(theme),

                  _menuTile(Icons.help_outline, "Pusat Bantuan", theme),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // LOGOUT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: () async {
                  await AuthService().logout();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade600,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Logout", style: TextStyle(fontSize: 16)),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // 🌙 DARK MODE TILE
  Widget _darkModeTile(ThemeProvider theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.isDark ? const Color(0xFF3E2723) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: theme.isDark ? Colors.black45 : Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(
          theme.isDark ? Icons.dark_mode : Icons.light_mode,
          color: theme.isDark ? Colors.white : Colors.brown,
          size: 28,
        ),
        title: Text(
          "Mode Gelap",
          style: TextStyle(
            fontSize: 16,
            color: theme.isDark ? Colors.white : Colors.black87,
          ),
        ),
        trailing: Switch(
          value: theme.isDark,
          activeColor: Colors.brown,
          onChanged: (value) => theme.toggleTheme(),
        ),
      ),
    );
  }

  // MENU TILE NORMAL
  Widget _menuTile(IconData icon, String title, ThemeProvider theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.isDark ? const Color(0xFF3E2723) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: theme.isDark ? Colors.black45 : Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: theme.isDark ? Colors.white : Colors.brown,
          size: 28,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            color: theme.isDark ? Colors.white : Colors.black87,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: theme.isDark ? Colors.white70 : Colors.black45,
        ),
        onTap: () {},
      ),
    );
  }
}
