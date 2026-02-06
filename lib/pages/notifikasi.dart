import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    //notif dummy
    final List<Map<String, String>> notifications = [
      {
        'title': 'Presensi Berhasil',
        'desc': 'Anda telah berhasil melakukan absen masuk pada pukul 07:30.',
        'time': '10 Menit yang lalu',
        'type': 'success'
      },
      {
        'title': 'Update Aplikasi',
        'desc': 'Versi terbaru Kantorku v2.0 tersedia. Segera update untuk fitur baru!',
        'time': '2 Jam yang lalu',
        'type': 'info'
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Notifikasi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF2731A1),
      ),
      body: notifications.isEmpty
          ? _buildEmptyState()
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: notifications.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = notifications[index];
                return _buildNotificationItem(item);
              },
            ),
    );
  }

  Widget _buildNotificationItem(Map<String, String> item) {
    IconData icon;
    Color color;

    switch (item['type']) {
      case 'success':
        icon = FontAwesomeIcons.circleCheck;
        color = Colors.green;
        break;
      case 'warning':
        icon = FontAwesomeIcons.circleExclamation;
        color = Colors.orange;
        break;
      default:
        icon = FontAwesomeIcons.circleInfo;
        color = const Color(0xFF2731A1);
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FaIcon(icon, color: color, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(item['desc']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 8),
                Text(item['time']!, style: const TextStyle(color: Colors.black38, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FaIcon(FontAwesomeIcons.bellSlash, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text('Belum ada notifikasi', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}