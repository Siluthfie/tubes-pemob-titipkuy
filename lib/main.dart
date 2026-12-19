import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tubes_titipkuy/pages/login_page.dart';
import 'package:tubes_titipkuy/providers/cart_provider.dart';
import 'package:tubes_titipkuy/providers/user_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const TitipKuyApp(),
    ),
  );
}

class TitipKuyApp extends StatelessWidget {
  const TitipKuyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TitipKuy',
      theme: ThemeData(
        primarySwatch: Colors.amber,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const LoginPage(),
    );
  }
}