import 'package:flutter/material.dart';

class CodigoScreen extends StatelessWidget {
  const CodigoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ListView(
          children: [
            const ListTile(
              title: Text("192144 - Daniel Leon"),
            ),
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/daniel.jpg',
              width: 500,
              height: 500,
              fit: BoxFit.contain, // 👈 muestra toda la imagen sin recortar
            ),
            const ListTile(
              
              title: Text("192141 - Joseph Arevalo"),
            ),
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/joseph.jpg',
              width: 500,
              height: 500,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
