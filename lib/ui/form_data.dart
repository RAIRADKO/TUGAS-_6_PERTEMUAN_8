import 'package:flutter/material.dart';
import 'package:tugas_6_pertemuan_8/ui/tampil_data.dart';

class FormData extends StatefulWidget {
  const FormData({Key? key}) : super(key: key);

  @override
  _FormDataState createState() => _FormDataState();
}

class _FormDataState extends State<FormData> {
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _tahunLahirController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _tahunLahirController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Data Mahasiswa'),
        backgroundColor: Colors.teal, 
      ),
      body: Form(
        key: _formKey, 
        child: Container(
          padding: const EdgeInsets.all(20.0), 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTextField(
                controller: _namaController,
                labelText: 'Nama Lengkap',
                icon: Icons.person,
              ),
              const SizedBox(height: 15),
              _buildTextField(
                controller: _nimController,
                labelText: 'NIM (Nomor Induk Mahasiswa)',
                icon: Icons.school,
                keyboardType: TextInputType.number, 
              ),
              const SizedBox(height: 15),
              _buildTextField(
                controller: _tahunLahirController,
                labelText: 'Tahun Lahir',
                icon: Icons.calendar_today,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 30),
              _buildTombolKirim(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        filled: true,
        fillColor: Colors.grey[100],
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '$labelText tidak boleh kosong';
        }
        return null;
      },
    );
  }

  Widget _buildTombolKirim() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal,
        padding: const EdgeInsets.symmetric(vertical: 15.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        textStyle: const TextStyle(fontSize: 18),
      ),
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          String nama = _namaController.text;
          String nim = _nimController.text;
          int tahunLahir = int.tryParse(_tahunLahirController.text) ?? 0;

          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => TampilData(
              nama: nama,
              nim: nim,
              tahunLahir: tahunLahir,
            ),
          ));
        }
      },
      child: const Text('Kirim Data'),
    );
  }
}