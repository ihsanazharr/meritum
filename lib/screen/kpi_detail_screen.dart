import 'package:flutter/material.dart';

class KpiDetailScreen extends StatelessWidget {
  final String title;
  final String score;

  const KpiDetailScreen({super.key, required this.title, required this.score});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Big Score Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text("Total $title", style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 10),
                  Text(score, style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(10)),
                    child: const Text("Memenuhi Target", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Align(alignment: Alignment.centerLeft, child: Text("Riwayat Penilaian (Bulan Ini)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
            const SizedBox(height: 15),
            
            // Logic tampilan berdasarkan Tipe KPI (Dummy Logic)
            if (title.contains("Rapat")) ...[
              _buildHistoryItem("Rapat DBU #1", "Hadir Tepat Waktu (21 Mar)", "+2 Poin"),
              _buildHistoryItem("Rapat Himpunan", "Hadir Tepat Waktu (25 Mar)", "+2 Poin"),
              _buildHistoryItem("Rapat DBU #2", "Telat < 30 Menit (28 Mar)", "+1 Poin"),
            ] else if (title.contains("Jurusan")) ...[
              _buildHistoryItem("Lomba UI/UX", "Juara 2 (Maks Poin 6)", "+6 Poin"),
            ] else if (title.contains("Task")) ...[
              _buildHistoryItem("Input Data Maba", "Selesai 100%", "Skor 5"),
              _buildHistoryItem("Design Feed IG", "Selesai 80%", "Skor 4"),
            ] else ...[
              _buildHistoryItem("Kegiatan Umum", "Partisipasi Aktif", "Terhitung"),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem(String event, String status, String point) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(status, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Text(point, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
        ],
      ),
    );
  }
}