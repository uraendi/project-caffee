import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'theme/theme_provider.dart';
import 'pages/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cafe App',

      // MODE TERANG & MODE GELAP
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFF6F2EF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.brown,
          foregroundColor: Colors.white,
        ),
        fontFamily: "Poppins",
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1B1310),
        primaryColor: Colors.brown.shade200,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.brown.shade900,
          foregroundColor: Colors.white,
        ),
        cardColor: const Color(0xFF2A1F1A),
        fontFamily: "Poppins",
      ),

      themeMode: theme.isDark ? ThemeMode.dark : ThemeMode.light,

      home: const LoginPage(),
    );
  }
}
