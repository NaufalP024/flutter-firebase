import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    // Kerangka material design aplikasi
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        centerTitle: true,
      ),

      // Center memastikan isi yang ada (child) harus meredam ke titik poros (tengah) layar.
      body: Center(
        // Padding: Mendekorasi komponen interior seolah-olah dilapisi bantal ke semua sisinya sejauh 20 titik point.
        child: Padding(
          padding: EdgeInsets.all(20.0),

          // Column: menampung item dan menyusunnya memanjang dari sumbu Y (atas/bawah)
          child: Column(
            // Konten dimulai dari rata tengah (karena Center tadi mendorong tengah)
            mainAxisAlignment: MainAxisAlignment.center,

            // children: Adalah list daftar elemen-elemen majemuk dari Column di atas.
            children: [
              // Logo atau judul
              Icon(
                Icons.login,
                size: 80,
                color: Colors.blue,
              ),

              SizedBox(height: 40),

              // Tombol login dengan Google
              ElevatedButton.icon(
                onPressed: () async {
                  User? user = await _auth.signInWithGoogle();

                  if (user != null) {
                    // Login sukses, pindah ke halaman home
                    if (!context.mounted) return;
                    Navigator.pushReplacementNamed(context, '/home');
                  } else {
                    // Login gagal atau dibatalkan
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Login dibatalkan atau gagal'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },

                icon: Image.asset(
                  'assets/google_logo.png',
                  height: 24,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.login); // fallback jika gambar tidak ada
                  },
                ),

                label: Text('Login dengan Google'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  minimumSize: Size(200, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}