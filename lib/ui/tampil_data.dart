import 'package:flutter/material.dart';

class TampilData extends StatelessWidget {
  final String nama;
  final String nim;
  final int tahunLahir;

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
          margin: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 5, 
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                mainAxisSize: MainAxisSize.min, 
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Data Anda:',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                  ),
                  const SizedBox(height: 20),
                  _buildDataRow(icon: Icons.person, label: 'Nama', value: nama),
                  _buildDataRow(icon: Icons.school, label: 'NIM', value: nim),
                  _buildDataRow(icon: Icons.calendar_today, label: 'Tahun Lahir', value: tahunLahir.toString()),
                  const Divider(height: 30, thickness: 1),
                  _buildDataRow(icon: Icons.cake, label: 'Perkiraan Umur', value: '$umur tahun'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDataRow({required IconData icon, required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.teal[300]),
          const SizedBox(width: 15),
          Text(
            '$label:',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}