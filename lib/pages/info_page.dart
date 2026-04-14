import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informasi Aplikasi')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informasi Aplikasi',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Aplikasi Flutter dengan Firebase Authentication',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'Fitur:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text('- Login dengan Google'),
            Text('- Dashboard Utama'),
            Text('- Form Data (SQLite)'),
            Text('- Informasi Aplikasi'),
          ],
        ),
      ),
    );
  }
}
