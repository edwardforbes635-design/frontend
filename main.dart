import 'package:flutter/material.dart';

// Centralized color palette
const Color kPurple = Color(0xFF4A27F2);
const Color kGreen = Color(0xFF007A3D);
const Color kGold = Color(0xFFFDB913);
const Color kLightBg = Color(0xFFF4F6F4);

// API base URL (compile-time; pass --dart-define=API_URL=https://your-backend.onrender.com)
const String kApiBaseUrl = String.fromEnvironment('API_URL', defaultValue: 'http://localhost:5000');

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Purple, Green, & Gold Layout',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: kPurple,
        scaffoldBackgroundColor: kLightBg,
        appBarTheme: const AppBarTheme(backgroundColor: kPurple, foregroundColor: kGold),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Getting screen width to make the layout responsive for web/desktop
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. THE BANNER (Purple Background with Gold Accent)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              decoration: const BoxDecoration(
                color: kPurple, // Deep Purple
                border: Border(
                  bottom: BorderSide(
                    color: kGold, // Gold Border Accent
                    width: 4,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'WELCOME TO THE SITE',
                    style: TextStyle(
                      color: kGold, // Gold text
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your sleek, tri-color Flutter layout is ready.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // 2. MAIN CONTENT AREA
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  // Example Feature Card using the Green accent
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: kGreen, // Deep Green
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Main Action Feature',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'This section highlights your primary content or call-to-action utilizing the green theme color.',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // A secondary button/element placeholder using Gold
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kGold, // Gold
                      foregroundColor: kPurple, // Purple text
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Explore More',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

