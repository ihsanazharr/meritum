import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/id_card_sheet.dart'; // Widget Pop-up ID Card
import '../widgets/web_layout_wrapper.dart'; // Widget Responsive Web
import 'profile_sub_screens.dart';      // Halaman Detail (History, Settings)

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // [RESPONSIVE WEB] Bungkus seluruh body dengan WebLayoutWrapper
      // Kita set background color wrapper sama dengan warna Header (Navy) agar menyatu
      body: WebLayoutWrapper(
        backgroundColor: const Color(0xFF0F172A), 
        child: Container(
          color: const Color(0xFFF1F5F9), // Warna asli background body (abu muda)
          height: MediaQuery.of(context).size.height, // Pastikan full height
          child: SingleChildScrollView(
            child: Column(
              children: [
                // 1. HEADER PROFILE (Gradient Navy)
                Container(
                  padding: const EdgeInsets.only(top: 60, bottom: 30, left: 20, right: 20),
                  decoration: const BoxDecoration(
                    color: Color(0xFF0F172A),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Tombol Settings di Pojok Kanan
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.settings, color: Colors.white),
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()));
                            },
                          )
                        ],
                      ),
                      // Foto Profil
                      const CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/user1.png'), // Pastikan file ada, atau ganti Icon
                        child: Icon(Icons.person, size: 50, color: Colors.grey), // Fallback jika gambar error
                      ),
                      const SizedBox(height: 15),
                      // Nama & Jabatan
                      Text("Nieto Salim Maula", style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                      Text("221511001 • Staff Ahli SENORMSDH", style: GoogleFonts.inter(fontSize: 12, color: Colors.white70)),
                      
                      const SizedBox(height: 25),
                      
                      // STATISTIK HEADER
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildHeaderStat("Peringkat", "#1", Icons.emoji_events),
                          _buildHeaderStat("Poin", "96.0", Icons.star),
                          _buildHeaderStat("Kehadiran", "100%", Icons.calendar_month),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 2. MAIN MENU LIST
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      // TOMBOL SPESIAL: ID CARD POP-UP (FLOATING SHEET)
                      GestureDetector(
                        onTap: () => showIdCardSheet(context), 
                        child: Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFF3B82F6), Color(0xFF2563EB)]),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))]
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.qr_code, color: Colors.white),
                              SizedBox(width: 10),
                              Text("Tampilkan ID Card Saya", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 25),
                      
                      // Menu Navigasi Biasa
                      _buildMenuItem(
                        context, 
                        icon: Icons.history, 
                        title: "Riwayat Penilaian", 
                        subtitle: "Lihat rapor kinerja bulanan",
                        destination: const ScoreHistoryScreen()
                      ),
                      _buildMenuItem(
                        context, 
                        icon: Icons.assignment_outlined, 
                        title: "Panduan Penilaian", 
                        subtitle: "Baca SOP dan aturan poin",
                        onTap: () {
                           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Fitur Download PDF belum tersedia")));
                        }
                      ),
                      _buildMenuItem(
                        context, 
                        icon: Icons.privacy_tip_outlined, 
                        title: "Kebijakan Privasi", 
                        subtitle: null,
                        onTap: (){}
                      ),
                      _buildMenuItem(
                        context, 
                        icon: Icons.help_outline, 
                        title: "Bantuan & Laporan", 
                        subtitle: "Hubungi Admin MSDH",
                        onTap: (){}
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),
                Text("FORGE App v1.0.0", style: TextStyle(color: Colors.grey[400], fontSize: 10)),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget Kecil untuk Statistik di Header
  Widget _buildHeaderStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.blueAccent, size: 20),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 10)),
      ],
    );
  }

  // Widget Kecil untuk Menu Item
  Widget _buildMenuItem(BuildContext context, {required IconData icon, required String title, String? subtitle, Widget? destination, Function()? onTap}) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade200)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: Colors.blue[800], size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12)) : null,
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap ?? () {
          if (destination != null) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => destination));
          }
        },
      ),
    );
  }
}