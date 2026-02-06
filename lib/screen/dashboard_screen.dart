import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../widgets/notification_sheet.dart';
import 'task_list_screen.dart';
import 'task_detail_screen.dart';
import 'kpi_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. CEK LEBAR LAYAR
    double screenWidth = MediaQuery.of(context).size.width;
    bool isWeb = screenWidth > 800; // Anggap di atas 800px adalah Web/Tablet

    return Scaffold(
      appBar: AppBar(
        // Di Web, kita geser title agar sejajar dengan konten
        title: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Halo, Acong Sukoco", style: GoogleFonts.inter(fontSize: 14, color: Colors.grey)),
                    Text("Staff Ahli - SENOR", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                  ],
                ),
                // Icon notifikasi tetap di kanan
              ],
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => showNotificationSheet(context),
            icon: const Icon(Icons.notifications_outlined),
          ),
          // Spacer agar icon tidak terlalu minggir di layar lebar
          SizedBox(width: isWeb ? 100 : 10), 
        ],
      ),
      body: Center(
        // 2. PEMBATAS LEBAR (Agar tidak melar full screen)
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // SCORECARD UTAMA
                // Di Web tingginya kita kurangi sedikit agar proporsional
                SizedBox(
                  height: isWeb ? 180 : null, 
                  child: _buildMainScoreCard(),
                ),
                
                const SizedBox(height: 25),
                
                // HEADER KPI
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Indikator Kinerja (Januari)", style: _headerStyle()),
                    Text("Bulan Ke-1", style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  ],
                ),
                const SizedBox(height: 15),

                // 3. GRID DINAMIS (Penting!)
                // HP: 2 Kolom, Web: 4 Kolom
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: isWeb ? 4 : 2, // <--- LOGIKA RESPONSIF
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: isWeb ? 1.6 : 1.4, // Di web kartu lebih lebar dikit
                  children: [
                    _buildKpiCard(context, "Kehadiran Rapat", "85%", "17/20 Poin", 0.85, Colors.green),
                    _buildKpiCard(context, "Task Completion", "Skor 4", "Progress 80%", 0.80, Colors.orange),
                    _buildKpiCard(context, "Himpunan", "10 Poin", "Hadir 5 Event", 1.0, Colors.blue),
                    _buildKpiCard(context, "Jurusan (KDT)", "6 Poin", "Juara 2 Lomba", 1.0, Colors.purple),
                    _buildKpiCard(context, "Delegator", "2 Poin", "Aktif UKM", 1.0, Colors.teal),
                    _buildKpiCard(context, "Lintas DBU", "2 Keg", "Bantu Kominfo", 0.5, Colors.redAccent),
                  ],
                ),

                const SizedBox(height: 25),

                // BAGIAN TUGAS
                // Di Web kita bisa pakai Row (Kiri kanan) alih-alih list ke bawah, 
                // tapi agar simpel, kita tetap list ke bawah tapi di dalam box terbatas.
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Tugas & Proker Aktif", style: _headerStyle()),
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const TaskListScreen()));
                      }, 
                      child: const Text("Lihat Semua")
                    )
                  ],
                ),
                
                // Di Web kita bisa tampilkan Grid tugas, di HP list ke bawah
                isWeb 
                ? Wrap( // Tampilan Web (Wrap)
                    spacing: 15,
                    runSpacing: 15,
                    children: [
                      SizedBox(width: 300, child: _buildTaskTile(context, "LPJ Kegiatan Diskusi KP", "Proker DBU - Deadline: 22 Mar", 0.75)),
                      SizedBox(width: 300, child: _buildTaskTile(context, "Input Data Maba", "Task Panitia - Deadline: 25 Mar", 0.40)),
                      SizedBox(width: 300, child: _buildTaskTile(context, "Rapat Rutin Jumat", "Absensi Wajib", 0.0)),
                    ],
                  )
                : Column( // Tampilan HP (List Kebawah)
                    children: [
                      _buildTaskTile(context, "LPJ Kegiatan Diskusi KP", "Proker DBU - Deadline: 22 Mar", 0.75),
                      _buildTaskTile(context, "Input Data Maba", "Task Panitia - Deadline: 25 Mar", 0.40),
                      _buildTaskTile(context, "Rapat Rutin Jumat", "Absensi Wajib", 0.0),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainScoreCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF334155)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF0F172A).withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 10))],
      ),
      child: Row(
        children: [
          CircularPercentIndicator(
            radius: 42.0,
            lineWidth: 8.0,
            percent: 0.96,
            center: const Text("96.0", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            progressColor: const Color(0xFF3B82F6),
            backgroundColor: Colors.white10,
            circularStrokeCap: CircularStrokeCap.round,
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center, // Agar vertikal center di web
              children: [
                const Text("Total Skor Kinerja", style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 5),
                const Text("Kandidat POTM!", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(8)),
                  child: const Text("Peringkat #1 di SENOR", style: TextStyle(color: Colors.white, fontSize: 10)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  // ... (Widget _buildKpiCard, _buildTaskTile, dan _headerStyle SAMA SEPERTI SEBELUMNYA, tidak perlu diubah isinya, hanya dipanggil)
  // Pastikan Anda meng-copy widget helper di bawah ini juga agar tidak error
  
  Widget _buildKpiCard(BuildContext context, String title, String value, String subValue, double percent, Color color) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => KpiDetailScreen(title: title, score: value)));
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.grey.shade100, blurRadius: 6, offset: const Offset(0, 2))],
          border: Border.all(color: Colors.grey.shade200)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 11, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Row(
                  children: [
                    Text(value, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                    const Spacer(),
                    Icon(percent >= 0.8 ? Icons.arrow_upward : Icons.horizontal_rule, size: 14, color: percent >= 0.8 ? Colors.green : Colors.grey)
                  ],
                ),
                Text(subValue, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
              ],
            ),
            LinearPercentIndicator(
              lineHeight: 4.0,
              percent: percent > 1.0 ? 1.0 : percent,
              padding: EdgeInsets.zero,
              progressColor: color,
              backgroundColor: color.withOpacity(0.1),
              barRadius: const Radius.circular(10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskTile(BuildContext context, String title, String subtitle, double progress) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => TaskDetailScreen(title: title)));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Row(
          children: [
            CircularPercentIndicator(
              radius: 18,
              lineWidth: 3,
              percent: progress,
              center: Text("${(progress*100).toInt()}", style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold)),
              progressColor: progress == 1.0 ? Colors.green : Colors.blueAccent,
              backgroundColor: Colors.grey.shade100,
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  Text(subtitle, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey, size: 18),
          ],
        ),
      ),
    );
  }

  TextStyle _headerStyle() => GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A));
}