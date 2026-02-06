import 'package:flutter/material.dart';
import 'task_detail_screen.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data Sesuai Konteks Himpunan
    final List<Map<String, String>> allTasks = [
      {'title': 'LPJ Kegiatan Diskusi KP', 'status': '75%', 'date': '22 Mar', 'type': 'Proker'},
      {'title': 'Input Data Maba 2025', 'status': '40%', 'date': '25 Mar', 'type': 'Task'},
      {'title': 'Persiapan Bahan Evaluasi DBU', 'status': '0%', 'date': '30 Mar', 'type': 'Task'},
      {'title': 'Jadi Panitia LDK (Logistik)', 'status': '100%', 'date': '20 Mar', 'type': 'Kepanitiaan'},
      {'title': 'Delegasi UKM Olahraga', 'status': '100%', 'date': '18 Mar', 'type': 'Delegasi'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Semua Tugas & Kegiatan", style: TextStyle(fontWeight: FontWeight.bold))),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: allTasks.length,
        itemBuilder: (context, index) {
          final task = allTasks[index];
          bool isCompleted = task['status'] == '100%';
          
          return Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(10),
            ),
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => TaskDetailScreen(title: task['title']!)));
              },
              leading: CircleAvatar(
                backgroundColor: isCompleted ? Colors.green.shade50 : Colors.blue.shade50,
                child: Icon(
                  isCompleted ? Icons.check : Icons.work_outline,
                  color: isCompleted ? Colors.green : Colors.blue,
                  size: 20,
                ),
              ),
              title: Text(task['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text("${task['type']} • Deadline: ${task['date']}", style: const TextStyle(fontSize: 12)),
              trailing: Chip(
                label: Text(task['status']!, style: const TextStyle(fontSize: 10, color: Colors.white)),
                backgroundColor: isCompleted ? Colors.green : Colors.orange,
                padding: EdgeInsets.zero,
                visualDensity: VisualDensity.compact,
              ),
            ),
          );
        },
      ),
    );
  }
}