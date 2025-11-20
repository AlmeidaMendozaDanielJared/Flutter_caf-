import 'package:flutter/material.dart';

class ConfiguraPage extends StatelessWidget {
  const ConfiguraPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F2),
      appBar: AppBar(
        backgroundColor: Colors.brown.shade700,
        elevation: 4,
        centerTitle: true,
        title: const Text(
          'Configuración',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              "Ajustes Generales",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
            const SizedBox(height: 20),

            // Tarjeta de opciones
            Expanded(
              child: ListView(
                children: [
                  _opcionItem(
                    icono: Icons.person_outline,
                    titulo: "Perfil",
                    subtitulo: "Editar información de usuario",
                    color: Colors.brown.shade400,
                  ),
                  _opcionItem(
                    icono: Icons.notifications_none,
                    titulo: "Notificaciones",
                    subtitulo: "Administrar alertas y recordatorios",
                    color: Colors.orange.shade400,
                  ),
                  _opcionItem(
                    icono: Icons.lock_outline,
                    titulo: "Privacidad",
                    subtitulo: "Gestionar permisos y seguridad",
                    color: Colors.teal.shade400,
                  ),
                  _opcionItem(
                    icono: Icons.palette_outlined,
                    titulo: "Tema",
                    subtitulo: "Cambiar apariencia visual",
                    color: Colors.purple.shade400,
                  ),
                  _opcionItem(
                    icono: Icons.help_outline,
                    titulo: "Ayuda",
                    subtitulo: "Soporte y preguntas frecuentes",
                    color: Colors.indigo.shade400,
                  ),
                  _opcionItem(
                    icono: Icons.logout,
                    titulo: "Cerrar sesión",
                    subtitulo: "Salir de tu cuenta",
                    color: Colors.red.shade400,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para las opciones
  Widget _opcionItem({
    required IconData icono,
    required String titulo,
    required String subtitulo,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      shadowColor: color.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icono, color: color, size: 26),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitulo,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
        onTap: () {},
      ),
    );
  }
}
