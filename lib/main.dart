import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false, // Menghilangkan tulisan debug
  home: WorkshopPage()
));

class WorkshopPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // 1. Garis 3 di kiri atas (Menu)
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            // Tambahkan aksi ketika tombol menu ditekan (misal: buka Drawer)
            print("Menu ditekan");
          },
        ),
        title: Text('Workshop Kampus'),
        backgroundColor: Colors.blueAccent,
        // 2. Lonceng di kanan atas (Notifikasi)
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              // Tambahkan aksi ketika ikon lonceng ditekan
              print("Notifikasi ditekan");
            },
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          WorkshopCard(
            title: 'Belajar Flutter Dasar',
            date: '12 Mei 2026',
            location: 'Lab Komputer 1',
            quota: '20',
          ),
          SizedBox(height: 16),
          WorkshopCard(
            title: 'Workshop UI/UX Design',
            date: '15 Mei 2026',
            location: 'Aula Utama',
            quota: '50',
          ),
        ],
      ),
    );
  }
}

class WorkshopCard extends StatelessWidget {
  final String title, date, location, quota;

  WorkshopCard({required this.title, required this.date, required this.location, required this.quota});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Divider(),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                SizedBox(width: 8),
                Text('Tanggal: $date'),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.location_on, size: 16, color: Colors.grey),
                SizedBox(width: 8),
                Text('Lokasi: $location'),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.people, size: 16, color: Colors.grey),
                SizedBox(width: 8),
                Text('Sisa Kuota: $quota Orang'),
              ],
            ),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: Text('Daftar Sekarang'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}