import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// 1. HALAMAN RIWAYAT NILAI (Score History)
class ScoreHistoryScreen extends StatelessWidget {
  const ScoreHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat Nilai")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildMonthCard("Maret 2025", "96.0", "Ranking #1", Colors.blue),
          _buildMonthCard("Februari 2025", "92.5", "Ranking #3", Colors.green),
          _buildMonthCard("Januari 2025", "88.0", "Ranking #5", Colors.orange),
        ],
      ),
    );
  }

  Widget _buildMonthCard(String month, String score, String rank, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(Icons.bar_chart, color: color)),
        title: Text(month, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(rank),
        trailing: Text(score, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
      ),
    );
  }
}

// 2. HALAMAN SETTINGS
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pengaturan Akun")),
      body: ListView(
        children: [
          ListTile(leading: const Icon(Icons.lock_outline), title: const Text("Ganti Password"), onTap: (){}),
          ListTile(leading: const Icon(Icons.notifications_none), title: const Text("Notifikasi"), trailing: Switch(value: true, onChanged: (v){})),
          ListTile(leading: const Icon(Icons.language), title: const Text("Bahasa"), subtitle: const Text("Indonesia"), onTap: (){}),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red), 
            title: const Text("Keluar Aplikasi", style: TextStyle(color: Colors.red)),
            onTap: () {
              // Logic Logout disini
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Logout Berhasil")));
            },
          ),
        ],
      ),
    );
  }
}

// 3. HALAMAN PROFIL ORANG LAIN (Saat klik Leaderboard)
class OtherUserProfileScreen extends StatelessWidget {
  final String name;
  final String role;
  
  const OtherUserProfileScreen({super.key, required this.name, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil Anggota")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(radius: 50, backgroundColor: Colors.grey, child: Icon(Icons.person, size: 50, color: Colors.white)),
            const SizedBox(height: 15),
            Text(name, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(role, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat("Peringkat", "#4"),
                _buildStat("Total Skor", "88.0"),
                _buildStat("Kehadiran", "90%"),
              ],
            ),
            const SizedBox(height: 30),
            const Divider(),
            const ListTile(title: Text("Email"), subtitle: Text("email@polban.ac.id"), leading: Icon(Icons.email_outlined)),
            const ListTile(title: Text("Departemen"), subtitle: Text("SENORMSDH"), leading: Icon(Icons.groups_outlined)),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}