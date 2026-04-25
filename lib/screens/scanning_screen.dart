import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ScanningScreen extends StatelessWidget {
  const ScanningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.network(
              "https://assets5.lottiefiles.com/packages/lf20_jcikwtux.json",
              height: 220,
            ),
            const SizedBox(height: 20),
            const Text(
              "AI is scanning the URL...",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}