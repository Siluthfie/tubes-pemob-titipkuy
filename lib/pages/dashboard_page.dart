import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tubes_titipkuy/pages/keranjang_page.dart';
import 'package:tubes_titipkuy/pages/login_page.dart';
import 'package:tubes_titipkuy/providers/cart_provider.dart';
import 'package:tubes_titipkuy/providers/user_provider.dart';
import 'package:tubes_titipkuy/widgets/item_card.dart';
import 'package:tubes_titipkuy/widgets/warung_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  String _kataKunci = '';
  final TextEditingController _namaController = TextEditingController();

  final List _daftarMenu = [
    {
      'namaItem': 'Nasi Ayam Geprek',
      'namaWarung': 'Kantin Teknik',
      'harga': 12000,
      'ikon': Icons.fastfood,
    },
    {
      'namaItem': 'Es Kopi Susu Gula Aren',
      'namaWarung': 'Kedai Kopi Kampus',
      'harga': 10000,
      'ikon': Icons.local_cafe,
    },
    {
      'namaItem': 'Mie Goreng Spesial',
      'namaWarung': 'Warung Bu Siti',
      'harga': 9000,
      'ikon': Icons.ramen_dining,
    },
    {
      'namaItem': 'Es Teh Manis Jumbo',
      'namaWarung': 'Kantin Pusat',
      'harga': 4000,
      'ikon': Icons.local_drink,
    },
  ];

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
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final cartProvider = context.watch<CartProvider>();

    final List<Widget> halamanTab = [
      _buildHalamanUtama(userProvider, cartProvider),
      _buildHalamanRiwayat(cartProvider),
      _buildHalamanAkun(userProvider),
    ];

    return Scaffold(
      body: SafeArea(child: halamanTab[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber.shade900,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Utama'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }

  Widget _buildHalamanUtama(UserProvider userProvider, CartProvider cartProvider) {
    final menuTersaring = _daftarMenu
        .where((menu) => menu['namaItem']
            .toString()
            .toLowerCase()
            .contains(_kataKunci.toLowerCase()))
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      _kataKunci = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Cari makanan, minuman, warung...',
                    prefixIcon: const Icon(Icons.search),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.notifications_none),
                onPressed: () {},
              ),
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart_outlined),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const KeranjangPage(),
                        ),
                      );
                    },
                  ),
                  if (cartProvider.totalItem > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${cartProvider.totalItem}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Halo, ${userProvider.namaUser}',
                      style: const TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Saldo: ${_formatRupiah(userProvider.saldo)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                  onPressed: () {
                    context.read<UserProvider>().topUpSaldo(10000);
                  },
                  icon: const Icon(Icons.add, color: Colors.black, size: 18),
                  label: const Text(
                    'Top Up',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Warung Terdekat',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                WarungCard(namaWarung: 'Kantin Teknik'),
                WarungCard(namaWarung: 'Kedai Kopi Kampus'),
                WarungCard(namaWarung: 'Warung Bu Siti'),
                WarungCard(namaWarung: 'Kantin Pusat'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Menu Makanan & Minuman',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...menuTersaring.map(
            (menu) => ItemCard(
              namaItem: menu['namaItem'],
              namaWarung: menu['namaWarung'],
              harga: menu['harga'],
              ikonPilihan: menu['ikon'],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHalamanRiwayat(CartProvider cartProvider) {
    if (cartProvider.riwayat.isEmpty) {
      return const Center(
        child: Text(
          'Belum ada riwayat pesanan titipan.',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cartProvider.riwayat.length,
      itemBuilder: (context, index) {
        final transaksi = cartProvider.riwayat[index];
        final items = transaksi['items'] as List;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Pesanan #${cartProvider.riwayat.length - index}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Chip(
                      label: Text(transaksi['status']),
                      backgroundColor: Colors.amber.shade100,
                    ),
                  ],
                ),
                const Divider(),
                ...items.map((item) => Text('• ${item['namaItem']} (${item['namaWarung']})')),
                const SizedBox(height: 8),
                Text(
                  'Total: ${_formatRupiah(transaksi['total'])}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.amber.shade900,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHalamanAkun(UserProvider userProvider) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.amber,
            child: Icon(Icons.person, size: 40, color: Colors.black),
          ),
          const SizedBox(height: 12),
          Text(
            userProvider.namaUser,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text('Saldo: ${_formatRupiah(userProvider.saldo)}'),
          const SizedBox(height: 24),
          TextField(
            controller: _namaController,
            decoration: const InputDecoration(
              labelText: 'Ubah Nama Pengguna',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
              onPressed: () {
                context.read<UserProvider>().ubahNama(_namaController.text);
                _namaController.clear();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: const Text(
                'Simpan Nama',
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () async {
              await context.read<UserProvider>().logout();
              if (!mounted) return;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
            child: const Text('Keluar (Logout)', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}