import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🔔 Notificaciones"),
        backgroundColor: Colors.deepPurple,
      ),
      body: const Center(
        child: Text(
          "Aquí verás tus notificaciones 📩",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}