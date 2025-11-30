

import 'package:flutter/material.dart';
import '../main.dart'; // Import main.dart untuk mengakses Named Routes

// a. Halaman Utama (HomePage)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Widget untuk tombol navigasi menggunakan Named Routes
  Widget _buildNavigationButton(
      BuildContext context, String text, String routeName) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        child: Text(text),
        onPressed: () {
          // Gunakan Navigator.pushNamed() untuk berpindah antar halaman
          Navigator.pushNamed(context, routeName); // Requirement: pushNamed()
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Icon(Icons.home, size: 50, color: Colors.blue),
            const SizedBox(height: 16),
            const Text(
              'HomePage',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'ini adalah halaman home Page.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black87),
            ),
            const SizedBox(height: 30),
            // Tombol navigasi ke Halaman Profil
            _buildNavigationButton(
              context,
              'Halaman Profile',
              profileRoute,
            ),
            // Tombol navigasi ke Halaman Pengaturan
            _buildNavigationButton(
              context,
              'Halaman Setttings',
              settingsRoute,
            ),
          ],
        ),
      ),
    );
  }
}
