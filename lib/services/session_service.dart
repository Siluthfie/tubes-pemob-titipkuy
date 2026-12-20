import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyNamaUser = 'nama_user';
  static const String _keySaldo = 'saldo_user';

  // 1. SIMPAN (Create / Update)
  static Future<void> simpanStatusLogin(bool status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, status);
  }

  static Future<void> simpanNama(String nama) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyNamaUser, nama);
  }

  static Future<void> simpanSaldo(int saldo) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keySaldo, saldo);
  }

  // 2. AMBIL (Read)
  static Future ambilDataSesi() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'isLoggedIn': prefs.getBool(_keyIsLoggedIn) ?? false,
      'namaUser': prefs.getString(_keyNamaUser) ?? 'Mahasiswa Polindra',
      'saldo': prefs.getInt(_keySaldo) ?? 50000,
    };
  }

  // 3. HAPUS (Delete)
  static Future<void> hapusSemuaSesi() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyIsLoggedIn);
    await prefs.remove(_keyNamaUser);
    await prefs.remove(_keySaldo);
  }
}