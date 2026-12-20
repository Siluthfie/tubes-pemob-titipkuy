import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tubes_titipkuy/pages/dashboard_page.dart';
import 'package:tubes_titipkuy/pages/login_page.dart';
import 'package:tubes_titipkuy/providers/cart_provider.dart';
import 'package:tubes_titipkuy/providers/user_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final userProvider = UserProvider();
  await userProvider.muatSesiLokal();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: userProvider),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: TitipKuyApp(isLoggedIn: userProvider.isLoggedIn),
    ),
  );
}

class TitipKuyApp extends StatelessWidget {
  final bool isLoggedIn;

  const TitipKuyApp({super.key, this.isLoggedIn = false});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TitipKuy',
      theme: ThemeData(
        primarySwatch: Colors.amber,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: isLoggedIn ? const DashboardPage() : const LoginPage(),
    );
  }
}