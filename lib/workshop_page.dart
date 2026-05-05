import 'package:flutter/material.dart';

class WorkshopPage extends StatelessWidget {
  const WorkshopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Workshop Kampus"),
      ),
      body: Container(
        color: const Color(0xFFF5F7FB), // background soft abu
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: const [
              WorkshopCard(
                judul: "Flutter Basic",
                tanggal: "10 Mei 2026",
                lokasi: "Lab Komputer A",
                kuota: "30 Orang",
              ),
              WorkshopCard(
                judul: "Cyber Security Fundamental",
                tanggal: "12 Mei 2026",
                lokasi: "Aula Kampus",
                kuota: "50 Orang",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WorkshopCard extends StatelessWidget {
  final String judul;
  final String tanggal;
  final String lokasi;
  final String kuota;

  const WorkshopCard({
    super.key,
    required this.judul,
    required this.tanggal,
    required this.lokasi,
    required this.kuota,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 Judul + Badge Kuota
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    judul,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    kuota,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),

            const SizedBox(height: 12),

            /// 🔹 Tanggal
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  tanggal,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 6),

            /// 🔹 Lokasi
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  lokasi,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 14),

            /// 🔹 Tombol
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () {},
                child: const Text(
                  "Daftar Sekarang",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}