import 'package:flutter/material.dart';
import 'menu_list_page.dart';
import 'profile.dart';

class Root extends StatefulWidget {
  final String nama; // Tempat menampung data dari login
  const Root({
    super.key,
    required this.nama,
  }); // Konstruktor untuk menerima data nama dari login
  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  int _selectedIndex = 0;
  // Ini adalah State yang paling penting di file ini.
  // Angka 0 berarti menu pertama (Beranda) yang aktif saat pertama kali dibuka.
  // Jika angka ini berubah jadi 1, maka layar akan otomatis berganti ke Profil.

  @override
  Widget build(BuildContext context) {
    // Daftar Halaman (List of Widgets) yang akan ditampilkan berdasarkan menu yang dipilih.
    final List<Widget> pages = [
      // widget.nama: Data nama yang tadi diterima dari Login, dikirimkan lagi ke HomePage dan ProfilePage.
      // Ini menunjukkan betapa pentingnya alur passing data.
      MenuListPage(username: widget.nama),
      ProfilePage(nama: widget.nama),
    ];
    return Scaffold(
      body: pages[_selectedIndex],
      // Bagian body tidak lagi berisi satu widget tetap, melainkan mengambil dari List pages berdasarkan angka _selectedIndex.
      // Jika index-nya 0, yang muncul HomePage. Jika 1, yang muncul ProfilePage.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex:
            _selectedIndex, // Memberi tahu menu mana yang harus menyala/aktif
        onTap: (index) {
          // Fungsi yang jalan kalau salah satu menu diklik
          setState(() {
            _selectedIndex = index; // Mengubah angka index sesuai yang diklik
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
