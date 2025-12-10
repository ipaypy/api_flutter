import 'package:flutter/material.dart';
import 'pages/contact_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'FLutter Api',
      home: ContactPages(),
    );
  }
}
