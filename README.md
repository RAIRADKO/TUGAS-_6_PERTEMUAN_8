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
