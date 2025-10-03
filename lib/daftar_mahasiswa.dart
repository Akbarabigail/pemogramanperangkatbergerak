import 'package:flutter/material.dart';

class DaftarMahasiswaPage extends StatelessWidget {
  const DaftarMahasiswaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mahasiswa = [
      {
        'nama': 'Akbar Leclerc',
        'nim': '20041085',
        'fakultas': 'Fakultas Ilmu Balap',
        'prodi': 'Ferrari',
        'email': 'vivascuderia@gmail.com',
        'hp': '08111231123',
        'alamat': 'Jl. Italia',
      },
      {
        'nama': 'Abigail Verstappen',
        'nim': '20041011',
        'fakultas': 'Fakultas Podium',
        'prodi': 'Redbull',
        'email': 'Tututurut@gmail.com',
        'hp': '08213421345',
        'alamat': 'Jl. Luxemborg',
      },
      {
        'nama': 'Rachman Russel',
        'nim': '20041012',
        'fakultas': 'Fakultas Ilmu Mercedes',
        'prodi': 'Mercedes Petronas',
        'email': 'Tungtungsahur@gmail.com',
        'hp': '083124562541',
        'alamat': 'Jl. Nabrak Tembok',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Mahasiswa')),
      body: mahasiswa.isEmpty
          ? const Center(child: Text('Belum ada data mahasiswa'))
          : ListView.builder(
              itemCount: mahasiswa.length,
              itemBuilder: (context, index) {
                final m = mahasiswa[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.person, size: 40),
                    title: Text(
                      m['nama']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("NIM: ${m['nim']}"),
                        Text("Fakultas: ${m['fakultas']}"),
                        Text("Prodi: ${m['prodi']}"),
                        Text("Email: ${m['email']}"),
                        Text("HP: ${m['hp']}"),
                        Text("Alamat: ${m['alamat']}"),
                      ],
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
