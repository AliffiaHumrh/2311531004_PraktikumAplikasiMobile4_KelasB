import 'package:flutter/material.dart';

void main() => runApp(const MyWidgetApp());

class MyWidgetApp extends StatelessWidget {
  const MyWidgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WidgetScreen(),
    );
  }
}

class WidgetScreen extends StatelessWidget {
  const WidgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: const Text("Vertical & Horizontal Widgets"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 51, 175, 16),
      ),
      body: Center(
        child: Column(
          // VERTICAL layout utama
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Bagian 1: Teks
            const Text(
              "Basic Widgets",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Bagian 2: Deretan icon horizontal
            Row(
              // HORIZONTAL layout
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.home,
                  size: 50,
                  color: Color.fromARGB(255, 32, 176, 0),
                ),
                SizedBox(width: 30),
                Icon(
                  Icons.favorite,
                  size: 50,
                  color: Color.fromARGB(255, 255, 17, 0),
                ),
                SizedBox(width: 30),
                Icon(Icons.star, size: 50, color: Colors.orange),
              ],
            ),
            const SizedBox(height: 30),

            // Bagian 3: Container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 178, 235, 169),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Ini adalah Container",
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 30),

            // Bagian 4: Tombol
            ElevatedButton.icon(
              onPressed: () {},
              label: const Text("Klik Saya"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 52, 169, 48),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
