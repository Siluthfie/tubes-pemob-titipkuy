import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tubes_titipkuy/providers/cart_provider.dart';
import 'package:tubes_titipkuy/providers/user_provider.dart';

class KeranjangPage extends StatelessWidget {
  const KeranjangPage({super.key});

  String _formatRupiah(int nominal) {
    String str = nominal.toString();
    String result = '';
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      result = str[i] + result;
      count++;
      if (count == 3 && i != 0) {
        result = '.$result';
        count = 0;
      }
    }
    return 'Rp $result';
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final userProvider = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Titipan'),
        backgroundColor: Colors.amber,
      ),
      body: cartProvider.keranjang.isEmpty
          ? const Center(
              child: Text(
                'Keranjang titipan masih kosong.\nPilih menu di beranda dulu yuk!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartProvider.keranjang.length,
                    itemBuilder: (context, index) {
                      final item = cartProvider.keranjang[index];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.fastfood, color: Colors.amber),
                          title: Text(item['namaItem']),
                          subtitle: Text(
                            '${item['namaWarung']} • ${_formatRupiah(item['harga'])}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                            onPressed: () {
                              context.read<CartProvider>().hapusItem(index);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    border: Border(top: BorderSide(color: Colors.grey.shade300)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Saldo Kamu:'),
                          Text(
                            _formatRupiah(userProvider.saldo),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total Bayar:',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            _formatRupiah(cartProvider.totalHarga),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.amber.shade900,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () {
                            final berhasil = context
                                .read<UserProvider>()
                                .bayarPesanan(cartProvider.totalHarga);

                            if (berhasil) {
                              context.read<CartProvider>().checkout();
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Pesanan berhasil dibuat! Cek di tab Riwayat.',
                                  ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Saldo tidak cukup! Silakan Top Up terlebih dahulu.',
                                  ),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            'Pesan Sekarang',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}