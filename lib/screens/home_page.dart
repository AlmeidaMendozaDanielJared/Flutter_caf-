import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5AB), // tono cálido tipo café con leche
      appBar: AppBar(
        title: const Text(
          "Unicafér",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 8,
        backgroundColor: const Color(0xFF6F4E37), // tono café oscuro
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFFFAF3E0), // color tipo pergamino
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFF6F4E37),
                image: DecorationImage(
                  image: AssetImage('assets/images/coffee_bg.jpg'),
                  fit: BoxFit.cover,
                  opacity: 0.5,
                ),
              ),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Menú Principal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black54,
                        blurRadius: 6,
                        offset: Offset(1, 2),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            _buildDrawerItem(
              icon: Icons.home,
              text: 'Inicio',
              onTap: () => Navigator.pushNamed(context, '/inicio'),
            ),
            _buildDrawerItem(
              icon: Icons.settings,
              text: 'Configuración',
              onTap: () => Navigator.pushNamed(context, '/configuracion'),
            ),
            _buildDrawerItem(
              icon: Icons.person,
              text: 'Perfil',
              onTap: () {},
            ),
            _buildDrawerItem(
              icon: Icons.contacts,
              text: 'Contactos',
              onTap: () {},
            ),
            _buildDrawerItem(
              icon: Icons.exit_to_app,
              text: 'Salir',
              onTap: () {},
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Banner superior con imagen difuminada y texto elegante
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: AssetImage('assets/images/cafe_banner.jpg'),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.5),
                      Colors.transparent,
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                child: const Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'La Café To Go ☕',
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                        shadows: [
                          Shadow(
                            color: Colors.black87,
                            blurRadius: 8,
                            offset: Offset(1, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // Descripción general
            const Text(
              'Desayunos, comidas, postres y snacks artesanales hechos con amor 💛',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF5B4636),
                fontFamily: 'Poppins',
                height: 1.5,
              ),
            ),
            const SizedBox(height: 25),

            // Secciones del menú
            _buildMenuCard(
              color: const Color(0xFFBCAAA4),
              title: 'Desayunos',
              items: const [
                'Huevos con jamón',
                'Jugo de frutas natural',
                'Café artesanal',
              ],
            ),
            _buildMenuCard(
              color: const Color(0xFFD7CCC8),
              title: 'Postres',
              items: const [
                'Cheesecake de frutos rojos',
                'Brownie con helado',
                'Tiramisú clásico',
              ],
            ),
            _buildMenuCard(
              color: const Color(0xFFE0C097),
              title: 'Snacks',
              items: const [
                'Panini caprese',
                'Empanadas argentinas',
                'Mini croissants de mantequilla',
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget auxiliar para crear las tarjetas del menú
  Widget _buildMenuCard({
    required Color color,
    required String title,
    required List<String> items,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      color: color,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3E2723),
              ),
            ),
            const SizedBox(height: 10),
            for (var item in items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  '• $item',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF4E342E),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget auxiliar para los ítems del Drawer
  Widget _buildDrawerItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF6F4E37)),
      title: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Color(0xFF3E2723),
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded,
          color: Color(0xFF6F4E37), size: 18),
      onTap: onTap,
    );
  }
}
