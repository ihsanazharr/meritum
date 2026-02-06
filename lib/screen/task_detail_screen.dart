import 'package:flutter/material.dart';

class TaskDetailScreen extends StatelessWidget {
  final String title;
  const TaskDetailScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Tugas")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(5)),
                  child: const Text("Proker DBU", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12)),
                ),
                const Spacer(),
                const Text("Deadline: 22 Mar 2025", style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 15),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            
            // SCORE CALCULATION INFO
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.orange.shade100)),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Aturan Penilaian Task:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.orange)),
                  SizedBox(height: 4),
                  Text("• 100% Selesai = Skor 5\n• 80% Selesai = Skor 4\n• 60% Selesai = Skor 3", style: TextStyle(fontSize: 11, color: Colors.black87)),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            const Text("Deskripsi:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 5),
            const Text(
              "Menyelesaikan Laporan Pertanggungjawaban (LPJ) untuk kegiatan Diskusi KP. Pastikan poin indikator keberhasilan sesuai dengan proposal awal.",
              style: TextStyle(color: Colors.grey, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text("Sub-Task:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            _buildCheckItem("Rekap Absensi Peserta (Real vs Target)", true),
            _buildCheckItem("Hitung Feedback GForm", true),
            _buildCheckItem("Upload Bukti Dokumentasi", false),
            
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F172A),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                ),
                child: const Text("Update Progress (Saat ini 75%)", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCheckItem(String text, bool isDone) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(isDone ? Icons.check_box : Icons.check_box_outline_blank, color: isDone ? Colors.green : Colors.grey),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: TextStyle(decoration: isDone ? TextDecoration.lineThrough : null))),
        ],
      ),
    );
  }
}