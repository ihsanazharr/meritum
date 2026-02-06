import 'package:flutter/material.dart';
import '../widgets/web_layout_wrapper.dart'; // Import Wrapper Responsive
import 'profile_sub_screens.dart'; // Import untuk navigasi ke Other Profile

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          // [RESPONSIVE WEB] Bungkus Judul agar di tengah saat layar lebar
          title: const WebLayoutWrapper(
            child: Text("Apresiasi", style: TextStyle(fontWeight: FontWeight.bold))
          ),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: Color(0xFF0F172A),
            indicatorColor: Color(0xFF3B82F6),
            tabs: [
              Tab(text: "People of The Month"),
              Tab(text: "DBU of The Month"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // TAB 1: PEOPLE (Dibungkus Wrapper)
            WebLayoutWrapper(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const Text("Periode Maret 2025", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                  const SizedBox(height: 15),
                  // Top 3 Podium
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildPodium(context, 2, "Zahwa", "92.5", Colors.grey),
                      _buildPodium(context, 1, "Nieto", "96.0", const Color(0xFFFFD700)),
                      _buildPodium(context, 3, "Farhan", "90.0", const Color(0xFFCD7F32)),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Text("Peringkat Staff Lainnya", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  // List Peringkat
                  _buildRankRow(context, 4, "Astria Rizka", "88.0", "SENORMSDH (Staff Ahli)"),
                  _buildRankRow(context, 5, "M. Ilham", "85.4", "SENORMSDH (Staff Ahli)"),
                  _buildRankRow(context, 6, "Dwika Ali", "82.1", "KOMINFO (Staff Muda)"),
                ],
              ),
            ),
            
            // TAB 2: DBU (Dibungkus Wrapper)
            WebLayoutWrapper(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                   _buildDbuCard(1, "SENORMSDH", "91.2", "Keaktifan Staff Tertinggi"),
                   _buildDbuCard(2, "KOMINFO", "88.5", "Output Proker Terbaik"),
                   _buildDbuCard(3, "PSDM", "86.0", "Feedback Peserta Baik"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Podium (Bisa diklik ke Profil Orang Lain)
  Widget _buildPodium(BuildContext context, int rank, String name, String score, Color color) {
    double height = rank == 1 ? 140 : (rank == 2 ? 110 : 90);
    
    return GestureDetector( 
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => OtherUserProfileScreen(name: name, role: "Staff Himpunan")));
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: rank == 1 ? 35 : 25,
            backgroundColor: Colors.grey.shade200,
            child: Text(name[0], style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 10),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(height: 5),
          Container(
            width: 70, height: height,
            decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: const BorderRadius.vertical(top: Radius.circular(8)), border: Border.all(color: color)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("#$rank", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
                const SizedBox(height: 5),
                Container(
                  width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 4), color: color,
                  child: Text(score, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget List Row (Bisa diklik ke Profil Orang Lain)
  Widget _buildRankRow(BuildContext context, int rank, String name, String score, String dept) {
    return Card(
      elevation: 0, margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade200)),
      child: ListTile(
        onTap: () { 
          Navigator.push(context, MaterialPageRoute(builder: (context) => OtherUserProfileScreen(name: name, role: dept)));
        },
        leading: Text("#$rank", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 16)),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(dept, style: const TextStyle(fontSize: 10)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)),
          child: Text(score, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
        ),
      ),
    );
  }

  // Widget DBU Card (Tidak perlu klik detail)
  Widget _buildDbuCard(int rank, String name, String score, String badge) {
    return Card(
      elevation: 0, margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade200)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Container(width: 40, height: 40, alignment: Alignment.center, decoration: BoxDecoration(color: rank == 1 ? Colors.orange.shade100 : Colors.grey.shade100, shape: BoxShape.circle), child: Text("#$rank", style: TextStyle(fontWeight: FontWeight.bold, color: rank == 1 ? Colors.orange : Colors.black))),
            const SizedBox(width: 15),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text(badge, style: TextStyle(fontSize: 11, color: Colors.green.shade700))])),
            Text(score, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
          ],
        ),
      ),
    );
  }
}