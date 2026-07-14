import 'dart:async';
import 'package:flutter/material.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // MEMASUKKAN LOGO SENDIRI DI SINI
            Image.asset(
              'assets/images/logo_app.PNG',
              width: 150, // Anda bisa atur sendiri ukuran lebarnya
              height: 150, // Anda bisa atur sendiri ukuran tingginya
              errorBuilder: (context, error, stackTrace) {
                // Jika gambar gagal dimuat/salah ketik nama file,
                // akan muncul ikon cadangan agar aplikasi tidak crash
                return const Icon(
                  Icons.broken_image,
                  size: 100,
                  color: Colors.white,
                );
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Finance App',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
