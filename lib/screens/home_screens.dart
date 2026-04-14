import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../pages/form_page.dart';
import '../pages/info_page.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    // Scaffold adalah kerangka utama dari layar Material Design.
    // Menyediakan fitur seperti AppBar di atas dan body di tengah layar.
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard Utama"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await _auth.signOut();
              if (!context.mounted) return;
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      // SingleChildScrollView: Membuat tampilan bisa di-scroll ke bawah supaya aman jika ukuran HP kekecilan.
      body: SingleChildScrollView(
        // Padding: Memberi blok ruang santai (jarak margin di sebelah dalam sisi luarnya) sebesar 20 pixel dari tepi bingkai HP.
        // child: HANYA menerima 1 elemen di dalamnya (seperti menugaskan Column di bawah).
        child: Padding(
          padding: EdgeInsets.all(20.0),
          // Column: Berguna menyusun komponen (multi-elemen/banyak turunan) secara vertikal lurus dari atas ke bawah.
          child: Column(
            // mainAxisAlignment: Mengatur posisi perataan secara vertikal. "start" memulai rendernya dari paling sisi atas.
            mainAxisAlignment: MainAxisAlignment.start,
            // children: List yang menampung rangkaian widget bersarang (jamak)
            children: [
              // Profil Section
              Icon(
                Icons.account_circle,
                size: 80,
                color: Colors.blue,
              ),
              SizedBox(height: 10),
              Text(
                'Selamat Datang!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // SizedBox: Sebuah kotak transparan dengan ukuran pastinya. Sering dipakai untuk menambah jarak kosong (sekatan).
              SizedBox(height: 10),
              // Card: Komponen bawaan yang seperti piring/kartu untuk menyajikan data secara estetik bergaya Material.
              Card(
                // elevation: Mendesain tingkat ketebalan efek bayangannya makin tinggi nilainya = makin hitam/nyata.
                elevation: 3,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text('Email:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(user?.email ?? 'Tidak ada email'),
                      SizedBox(height: 10),
                      Text('Nama:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(user?.displayName ?? '-'),
                    ],
                  ),
                ),
              ),
              // SizedBox untuk memberi relaksasi sebelum menu
              SizedBox(height: 30),

              // Menu Navigasi Section
              Text(
                'Menu Utama',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Divider: Widget untuk menggambar seutas garis abu-abu tipis pembatas mendatar.
              Divider(),
              SizedBox(height: 10),

              // Menu 1: Form Input
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const FormPage()),
                  );
                },
                icon: const Icon(Icons.edit),
                label: const Text('Isi Form Data (SQLite)'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
              const SizedBox(height: 16),

              // Menu 2: Information Page
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const InfoPage()),
                  );
                },
                icon: const Icon(Icons.info),
                label: const Text('Informasi Aplikasi'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}