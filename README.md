# Penjelasan Proses Passing Data (Flutter)

Dokumen ini menjelaskan alur pengiriman (passing) data dari halaman form (`lib/ui/form_data.dart`) ke halaman tampilan hasil (`lib/ui/tampil_data.dart`) dalam aplikasi Flutter ini.

Proses ini menggunakan metode **Constructor Parameter Passing** melalui `Navigator`.

## Alur Proses

### 1. Pengiriman Data (dari `form_data.dart`)

Halaman ini bertugas mengumpulkan input dari pengguna dan mengirimkannya saat tombol "Kirim Data" ditekan.

* **Pengumpulan Data**: Data diambil dari `TextEditingController` (misal: `_namaController.text`).
* **Navigasi**: Proses pengiriman terjadi di dalam *event* `onPressed` pada `ElevatedButton`.
* **Aksi**: Kita menggunakan `Navigator.of(context).push()` untuk berpindah halaman.
* **Pengiriman via Constructor**: Saat membuat halaman `TampilData` di dalam `MaterialPageRoute`, kita memasukkan data yang sudah dikumpulkan ke dalam *constructor* halaman tersebut.

**Contoh Kode di `form_data.dart`:**

```dart
// ... di dalam onPressed
String nama = _namaController.text;
String nim = _nimController.text;
int tahunLahir = int.tryParse(_tahunLahirController.text) ?? 0;

// Navigasi sambil mengirim data
Navigator.of(context).push(MaterialPageRoute(
  builder: (context) => TampilData(
    nama: nama,         // <-- Data nama dikirim
    nim: nim,           // <-- Data NIM dikirim
    tahunLahir: tahunLahir, // <-- Data tahun lahir dikirim
  ),
));
```

# Penerimaan Data (di tampil_data.dart)

Halaman TampilData adalah StatelessWidget yang disiapkan untuk menerima data saat dibuat.

* **Deklarasi Variabel**: Class TampilData mendeklarasikan variabel final untuk menyimpan data yang akan diterima (nama, nim, tahunLahir).
* **Constructor**: Constructor TampilData mewajibkan parameter (required) untuk variabel-variabel tersebut. Di sinilah data yang dikirim dari FormData "ditangkap" dan disimpan.
* **Penggunaan Data**: Di dalam method build, data yang sudah tersimpan di variabel final (seperti nama, nim, tahunLahir) digunakan untuk menghitung umur dan ditampilkan ke layar.

**Contoh Kode di `tampil_data.dart`:**

```dart
import 'package:flutter/material.dart';

class TampilData extends StatelessWidget {
  // 1. Deklarasi variabel untuk menampung data
  final String nama;
  final String nim;
  final int tahunLahir;

  // 2. Constructor untuk menerima data
  const TampilData({
    Key? key,
    required this.nama,
    required this.nim,
    required this.tahunLahir,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int umur = 0;
    if (tahunLahir > 0) {
      umur = DateTime.now().year - tahunLahir;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasil Data Mahasiswa'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Container(
          // ...
          child: Column(
            // ...
            children: [
              // 3. Data yang diterima digunakan di sini
              _buildDataRow(icon: Icons.person, label: 'Nama', value: nama),
              _buildDataRow(icon: Icons.school, label: 'NIM', value: nim),
              _buildDataRow(icon: Icons.calendar_today, label: 'Tahun Lahir', value: tahunLahir.toString()),
              // ...
              _buildDataRow(icon: Icons.cake, label: 'Perkiraan Umur', value: '$umur tahun'),
            ],
          ),
          // ...
        ),
      ),
    );
  }
  
  // ... (Widget _buildDataRow)
}
