import 'package:flutter/material.dart';

class DesktopLayout extends StatelessWidget {
  const DesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vista de Escritorio')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.desktop_windows, size: 100, color: Colors.green),
            SizedBox(width: 20),
            Text(
              'Diseño optimizado para escritorio 💻',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
