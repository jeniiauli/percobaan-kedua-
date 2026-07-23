import 'package:flutter/material.dart';
import 'form_peminjaman.dart'; // Import file kedua, biar bisa pakai class FormPeminjaman

void main() {
  runApp(const MyApp()); // Titik awal aplikasi, ini yang pertama dijalankan
}

// Widget root aplikasi, isinya cuma pengaturan umum (judul, warna tema, halaman awal)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Peminjaman Buku',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), // Tema warna biru
      ),
      home: const DaftarPeminjaman(), // Halaman pertama yang muncul
    );
  }
}

// Halaman 1: menampilkan daftar peminjaman buku
// Pakai StatefulWidget karena datanya bisa berubah (nambah data baru)
class DaftarPeminjaman extends StatefulWidget {
  const DaftarPeminjaman({super.key});

  @override
  State<DaftarPeminjaman> createState() => _DaftarPeminjamanState();
}

class _DaftarPeminjamanState extends State<DaftarPeminjaman> {
  // List kosong buat nyimpen data peminjaman
  // Tiap data berbentuk Map (key-value), contoh: {'nama': 'Budi', 'buku': 'Laskar Pelangi'}
  List<Map<String, String>> daftar = [];

  // Fungsi buat nambah data baru ke dalam list
  // setState() dipanggil supaya tampilan otomatis refresh setelah data ditambah
  void tambahData(Map<String, String> data) {
    setState(() {
      daftar.add(data);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Daftar Peminjaman Buku'),
      ),
      // Kalau list masih kosong, tampilkan teks. Kalau sudah ada isi, tampilkan sebagai list.
      body: daftar.isEmpty
          ? const Center(child: Text('Belum ada data peminjaman'))
          : ListView.builder(
              itemCount: daftar.length, // Jumlah item = jumlah data di list
              itemBuilder: (context, index) {
                final item = daftar[index]; // Ambil 1 data sesuai urutan
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.menu_book, color: Colors.blue),
                    title: Text(item['nama']!),
                    subtitle: Text(
                      'Buku: ${item['buku']}\nKelas: ${item['kelas']} - ${item['jurusan']}\nTanggal: ${item['tanggal']}',
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
      // Tombol bulat (+) di kanan bawah untuk membuka form tambah data
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () async {
          // Navigator.push = pindah ke halaman form
          // "await" dipakai supaya kita bisa nunggu hasil dari halaman form setelah ditutup
          final hasil = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormPeminjaman()),
          );
          // Kalau ada data yang dikirim balik dari form (tidak null), baru ditambahkan ke list
          if (hasil != null) {
            tambahData(hasil);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}