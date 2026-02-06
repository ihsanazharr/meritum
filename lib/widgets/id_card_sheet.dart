import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void showIdCardSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        height: 500,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Handle Bar
            Container(
              width: 50, height: 5,
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(height: 30),
            Text("KARTU ANGGOTA DIGITAL", style: GoogleFonts.inter(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 20),
            
            // THE ID CARD
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: Stack(
                children: [
                  // Pattern Background (Decoration)
                  Positioned(
                    right: -20, top: -20,
                    child: Icon(Icons.qr_code_2, size: 150, color: Colors.white.withOpacity(0.05)),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(Icons.nfc, color: Colors.white54),
                            Text("HIMAKOM POLBAN", style: GoogleFonts.inter(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const Spacer(),
                        Text("Nieto Salim Maula", style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        Text("221511001", style: GoogleFonts.inter(color: Colors.white70, fontSize: 14, letterSpacing: 1)),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            _buildTag("STAFF AHLI"),
                            const SizedBox(width: 10),
                            _buildTag("SENORMSDH"),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text("Scan QR ini untuk Absensi Rapat", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            const Icon(Icons.qr_code_scanner, size: 40, color: Color(0xFF0F172A)),
          ],
        ),
      );
    },
  );
}

Widget _buildTag(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: Colors.white24,
      borderRadius: BorderRadius.circular(5),
      border: Border.all(color: Colors.white30)
    ),
    child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
  );
}