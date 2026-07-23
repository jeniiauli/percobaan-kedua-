import 'package:flutter/material.dart';

// Halaman 2: form untuk mengisi data peminjaman buku baru
// Pakai StatefulWidget karena isi form (teks yang diketik) dianggap "state" yang berubah
class FormPeminjaman extends StatefulWidget {
  const FormPeminjaman({super.key});

  @override
  State<FormPeminjaman> createState() => _FormPeminjamanState();
}

class _FormPeminjamanState extends State<FormPeminjaman> {
  // TextEditingController = alat untuk "membaca" apa yang diketik user di kolom teks
  // Satu controller untuk satu kolom input
  final namaController = TextEditingController();
  final nisnController = TextEditingController();
  final jurusanController = TextEditingController();
  final kelasController = TextEditingController();
  final bukuController = TextEditingController();
  final tanggalController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Tambah Peminjaman'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // ListView dipakai (bukan Column biasa) supaya form bisa di-scroll
        // kalau keyboard menutup sebagian layar
        child: ListView(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: nisnController,
              decoration: const InputDecoration(labelText: 'NISN'),
              keyboardType: TextInputType.number, // Keyboard angka saja
            ),
            TextField(
              controller: jurusanController,
              decoration: const InputDecoration(labelText: 'Jurusan'),
            ),
            TextField(
              controller: kelasController,
              decoration: const InputDecoration(labelText: 'Kelas'),
            ),
            TextField(
              controller: bukuController,
              decoration: const InputDecoration(labelText: 'Buku yang Dipinjam'),
            ),
            TextField(
              controller: tanggalController,
              decoration: const InputDecoration(
                labelText: 'Tanggal (contoh: 23-07-2026)',
              ),
            ),
            const SizedBox(height: 24), // Jarak kosong sebelum tombol
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () {
                // Mengumpulkan semua data dari controller ke dalam satu Map
                final data = {
                  'nama': namaController.text,
                  'nisn': nisnController.text,
                  'jurusan': jurusanController.text,
                  'kelas': kelasController.text,
                  'buku': bukuController.text,
                  'tanggal': tanggalController.text,
                };
                // Navigator.pop dengan parameter data = kembali ke halaman sebelumnya
                // sambil "membawa" data hasil inputan ini
                Navigator.pop(context, data);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}