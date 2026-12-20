import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:tubes_titipkuy/main.dart';
import 'package:tubes_titipkuy/providers/cart_provider.dart';
import 'package:tubes_titipkuy/providers/user_provider.dart';

void main() {
  testWidgets('Halaman Login TitipKuy berhasil dimuat', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => UserProvider()),
          ChangeNotifierProvider(create: (_) => CartProvider()),
        ],
        child: const TitipKuyApp(),
      ),
    );

    // Memastikan logo dan tombol login tampil di halaman awal
    expect(find.text('titip\nkuy'), findsOneWidget);
    expect(find.textContaining('Login'), findsOneWidget);
  });
}