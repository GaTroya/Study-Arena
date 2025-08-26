import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("⚙️ Configuración"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ====== AUDIO ======
          ListTile(
            leading: const Icon(Icons.music_note, color: Colors.blue),
            title: const Text("Música de fondo"),
            trailing: Switch(
              value: true, // Conectar a tus settings
              onChanged: (val) {
                // Aquí activas/desactivas música
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.volume_up, color: Colors.green),
            title: const Text("Efectos de sonido"),
            trailing: Switch(
              value: true, // Conectar a tus settings
              onChanged: (val) {
                // Aquí activas/desactivas sonidos de respuestas, clics, etc.
              },
            ),
          ),
          const Divider(),

          // ====== CUENTA ======
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Cerrar sesión"),
            onTap: () {
              // Acción para cerrar sesión
            },
          ),
          const Divider(),

          // ====== INFO DEL JUEGO ======
          ListTile(
            leading: const Icon(Icons.info, color: Colors.purple),
            title: const Text("Créditos del juego"),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  title: const Text("👨‍💻 Créditos"),
                  content: const Text(
                    "Aplicación desarrollada como Proyecto de Grado en la "
                        "Universidad CESMAG por:\n\n"
                        "- Cristian Camilo Campo\n"
                        "- Sergio Cabrera Mesa\n"
                        "- Gabriel Felipe Troya\n\n"
                        "Programa: Ingeniería de Sistemas\n"
                        "📚 Proyecto de grado 2025",
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text("Cerrar"),
                    ),
                  ],
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.privacy_tip, color: Colors.teal),
            title: const Text("Política de privacidad"),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  title: const Text("🔒 Política de privacidad"),
                  content: const Text(
                    "Este juego no recopila datos personales sensibles.\n\n"
                        "La información de progreso se almacena únicamente en el dispositivo "
                        "y no se comparte con terceros.",
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text("Entendido"),
                    ),
                  ],
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.verified, color: Colors.orange),
            title: const Text("Versión del juego"),
            trailing: const Text(
              "v1.0.0",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
