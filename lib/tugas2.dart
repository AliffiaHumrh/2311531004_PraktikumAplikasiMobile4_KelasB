import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profil Saya'),
          backgroundColor: const Color.fromARGB(255, 246, 146, 255),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const SizedBox(height: 40),
              // Foto Profil menggunakan CircleAvatar dan Image.asset
              CircleAvatar(
                radius: 80,
                backgroundColor: Colors.white,
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/profil.jpg',
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Nama
              const Text(
                "Aliffia Humairah",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              // NIM
              const Text(
                "2311531004",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const Divider(
                height: 40,
                thickness: 1,
                indent: 50,
                endIndent: 50,
                color: Colors.grey,
              ),
              // Informasi Kontak dalam Container dengan Icon dan Text
              _buildInfoContainer(
                icon: Icons.location_on,
                text: "Kapalo Koto, Kota Padang",
              ),
              _buildInfoContainer(icon: Icons.phone, text: "08123456789"),
              _buildInfoContainer(icon: Icons.school, text: "Informatika"),
              const SizedBox(height: 20),
              // Tombol untuk aksi
              ElevatedButton(
                onPressed: () {
                  print("Tombol ditekan");
                },
                child: const Text("Hubungi Saya"),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildInfoContainer({required IconData icon, required String text}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Colors.blueGrey.shade50,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          spreadRadius: 2,
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: <Widget>[
        Icon(icon, color: Colors.indigo),
        const SizedBox(width: 15),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
      ],
    ),
  );
}
