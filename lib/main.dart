import 'package:flutter/material.dart';

void main() => runApp(const BadIceCreamApp());

class BadIceCreamApp extends StatelessWidget {
  const BadIceCreamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFD3D3D3), // Fondo gris del diseño
        body: const IceCreamList(),
      ),
    );
  }
}

class IceCreamList extends StatelessWidget {
  const IceCreamList({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 15),
          // --- HEADER CON WIDGET DE HELADO ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Reemplazamos el Image.network por un Icon Widget
                const Icon(
                  Icons.icecream_rounded, 
                  color: Color(0xFFC08497), 
                  size: 45,
                ),
                const SizedBox(width: 10),
                const Text(
                  'BAD ICE CREAM',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFFC08497),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          // Barra de búsqueda con borde negro circular
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.black, width: 2.5),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 15),
                    child: Icon(Icons.search, color: Colors.black, size: 28),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 25),
          // Lista de helados
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              children: [
                _buildIceCreamItem('https://images.unsplash.com/photo-1563805042-7684c019e1cb?q=80&w=400'),
                const SizedBox(height: 15),
                _buildIceCreamItem('https://images.unsplash.com/photo-1501443762994-82bd5dace89a?q=80&w=400'),
                const SizedBox(height: 15),
                _buildIceCreamItem('https://raw.githubusercontent.com/a23308051281165-debug/ImagenesHelados/refs/heads/main/images.jpg'),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIceCreamItem(String imageUrl) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // Imagen
        ClipRRect(
          child: Image.network(
            imageUrl,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        // Botón ORDENAR
        Positioned(
          bottom: 15,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFE5E5E5).withOpacity(0.95),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Text(
              'ORDENAR',
              style: TextStyle(
                color: Color(0xFFC08497),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}