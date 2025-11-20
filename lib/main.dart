import 'package:flutter/material.dart';
import 'package:cafe/screens/configura_page.dart';
import 'package:cafe/screens/home_page.dart';
import 'package:cafe/screens/inicio_page.dart';
import 'package:cafe/screens/registro_usuario.dart'; // 👈 Importante

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Lista de Navegacion",
      theme: ThemeData(
        primaryColor: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/inicio': (context) => InicioPage(),
        '/configuracion': (context) => ConfiguraPage(),
        '/registro': (context) => RegistroUsuario(), // 👈 Nueva ruta añadida
      },
    );
  }
}
