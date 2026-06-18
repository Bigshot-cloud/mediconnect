import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _buildNotificationTile(
            'Appointment Confirmed',
            'Your appointment with Dr. Ama Mensah is scheduled for tomorrow at 10:00 AM.',
            '2h ago',
            Icons.check_circle_outline,
            Colors.green,
          ),
          _buildNotificationTile(
            'New Message',
            'Dr. Kofi Asante sent you a message regarding your last lab results.',
            '5h ago',
            Icons.message_outlined,
            Colors.indigo,
          ),
          _buildNotificationTile(
            'Health Tip of the Day',
            'Remember to drink at least 8 glasses of water daily to stay hydrated.',
            '1d ago',
            Icons.lightbulb_outline,
            Colors.amber,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile(String title, String body, String time, IconData icon, Color color) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(icon, color: color),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(body),
      trailing: Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }
}
