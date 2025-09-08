import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hasanbaba/home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFF8A65), Color(0xFFE65100)],
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                'Foodgo',
                style: GoogleFonts.pacifico(fontSize: 48, color: Colors.white),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 20,
              child: Row(
                children: [
                  Image.asset('assets/burger1.png', width: 140),
                  const SizedBox(width: 12),
                  Image.asset('assets/burger2.png', width: 140),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
