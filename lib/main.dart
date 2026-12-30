import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
        body: Center(child: Text('Kertajaya Food')),
      );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Pemesanan Makanan KA Kertajaya',
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFFE8650A),
          inputDecorationTheme:
              const InputDecorationTheme(border: OutlineInputBorder()),
        ),
        home: const HomePage(),
      );
}
