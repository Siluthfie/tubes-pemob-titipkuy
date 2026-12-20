import 'package:flutter/material.dart';
import 'package:tubes_titipkuy/services/session_service.dart';

class UserProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _namaUser = 'Mahasiswa Polindra';
  int _saldo = 50000;

  bool get isLoggedIn => _isLoggedIn;
  String get namaUser => _namaUser;
  int get saldo => _saldo;

  // Memuat data tersimpan dari SharedPreferences saat aplikasi dibuka
  Future<void> muatSesiLokal() async {
    final data = await SessionService.ambilDataSesi();
    _isLoggedIn = data['isLoggedIn'] as bool;
    _namaUser = data['namaUser'] as String;
    _saldo = data['saldo'] as int;
    notifyListeners();
  }

  // Menyimpan status login ke SharedPreferences
  Future<void> loginLokal() async {
    _isLoggedIn = true;
    await SessionService.simpanStatusLogin(true);
    await SessionService.simpanNama(_namaUser);
    await SessionService.simpanSaldo(_saldo);
    notifyListeners();
  }

  Future<void> ubahNama(String namaBaru) async {
    if (namaBaru.trim().isNotEmpty) {
      _namaUser = namaBaru.trim();
      await SessionService.simpanNama(_namaUser);
      notifyListeners();
    }
  }

  Future<void> topUpSaldo(int nominal) async {
    _saldo += nominal;
    await SessionService.simpanSaldo(_saldo);
    notifyListeners();
  }

  bool bayarPesanan(int totalBayar) {
    if (_saldo >= totalBayar) {
      _saldo -= totalBayar;
      SessionService.simpanSaldo(_saldo);
      notifyListeners();
      return true;
    }
    return false;
  }

  // Menghapus seluruh data lokal saat Logout
  Future<void> logout() async {
    await SessionService.hapusSemuaSesi();
    _isLoggedIn = false;
    _namaUser = 'Mahasiswa Polindra';
    _saldo = 50000;
    notifyListeners();
  }
}