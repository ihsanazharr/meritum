import 'package:flutter/material.dart';

void showNotificationSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Notifikasi", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
              ],
            ),
            const Divider(),
            _buildNotifItem("Tugas Baru", "Anda ditugaskan di Proker Border Wisuda.", "2 menit lalu", Colors.blue),
            _buildNotifItem("Peringatan", "Absensi Rapat DBU belum diisi.", "1 jam lalu", Colors.orange),
            _buildNotifItem("Info Himpunan", "Rapat Staf Dept. Senor besok sore.", "5 jam lalu", Colors.green),
          ],
        ),
      );
    },
  );
}

Widget _buildNotifItem(String title, String desc, String time, Color color) {
  return ListTile(
    contentPadding: EdgeInsets.zero,
    leading: CircleAvatar(
      backgroundColor: color.withOpacity(0.1),
      child: Icon(Icons.notifications, color: color, size: 20),
    ),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(desc, style: const TextStyle(fontSize: 12)),
        Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    ),
  );
}