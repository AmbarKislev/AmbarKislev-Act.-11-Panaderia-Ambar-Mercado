import 'package:flutter/material.dart';

void main() => runApp(const PanaderiaApp());

class PanaderiaApp extends StatelessWidget {
  const PanaderiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.brown, useMaterial3: true),
      home: const BebidasScreen(),
    );
  }
}

class BebidasScreen extends StatelessWidget {
  const BebidasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de datos actualizada con conceptos de panadería
    final List<Map<String, String>> bebidas = [
      {
        'nombre': 'Avena Caliente con Canela',
        'precio': '\$30',
        'imagen':
           "https://raw.githubusercontent.com/AmbarKislev/Act.-11-Panaderia-Ambar-Mercado/refs/heads/main/avena_caliente_1_025bdb492b.jpg",
      },
      {
        'nombre': 'Chocolate Abuelita',
        'precio': '\$25',
        // Corrected URL for 'Chocolate de la Abuela' to a valid image
        'imagen':
            'https://raw.githubusercontent.com/AmbarKislev/Act.-11-Panaderia-Ambar-Mercado/refs/heads/main/chocolate.jpg',
      },
      {
        'nombre': 'Té de Frutos Rojos',
        'precio': '\$35',
        // Corrected URL for 'Té de Frutos Rojos' to a valid image
        'imagen':
            'https://raw.githubusercontent.com/AmbarKislev/Act.-11-Panaderia-Ambar-Mercado/refs/heads/main/te%20de%20frutos.jpg',
      },
    ];

    return Scaffold(
      // Se usa extendBodyBehindAppBar para que el degradado cubra toda la pantalla
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF5D4037), size: 30),
          onPressed: () {},
        ),
        title: const Text(
          'Bebidas',
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2196F3), // Color Azul solicitado
          ),
        ),
      ),
      body: Container(
        // Aplicación del degradado de fondo basado en tu imagen
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF9E3), // Crema suave superior
              Colors.white, // Blanco inferior
            ],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.only(top: 100, bottom: 20),
          itemCount: bebidas.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF8D6E63),
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 80,
                      backgroundColor: Colors.white,
                      // The `NetworkImage` now uses the corrected URLs
                      backgroundImage: NetworkImage(bebidas[index]['imagen']!),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    bebidas[index]['nombre']!,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF4E342E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    bebidas[index]['precio']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF795548),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
