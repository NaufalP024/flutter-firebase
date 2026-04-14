import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import "screens/login_screens.dart";
import "screens/home_screens.dart";
import "services/auth_service.dart";

// Fungsi utama untuk menjalankan aplikasi Flutter.
// void main() {
//   runApp(const MyApp());
// }
void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp()); // ganti dengan widget utama Anda
}

// Kelas utama aplikasi yang mendefinisikan tema dan halaman awal.
class MyApp extends StatelessWidget {
  MyApp({super.key});

  final AuthService _auth = AuthService();

  @override
  // Fungsi build untuk membangun tampilan aplikasi.
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meeting 5: Form & Navigation',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      // Mengecek apakah user sudah login atau belum untuk menentukan halaman pertama
      initialRoute: _auth.isUserLoggedIn() ? '/home' : '/login',
      routes: {
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(), // Memakai HomeScreen Firebase
        // Jika Anda masih ingin memakai HomePage yang lama, Anda bisa mengganti rutenya, misalnya:
        // '/old_home': (context) => const HomePage(),
      },
    ); // MaterialApp
  }
}
