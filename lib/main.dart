import 'package:flutter/material.dart';

void main() => runApp(const AppLibreria());

class AppLibreria extends StatelessWidget {
  const AppLibreria({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, 
      home: Productos()
    );
  }
}

class Productos extends StatelessWidget {
  const Productos({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Definimos la lista 'items' que te faltaba
    final List<Map<String, String>> items = [
      {
        'titulo': 'Libros de Ficción',
        'subtitulo': 'Best sellers 2024',
        'img': 'https://raw.githubusercontent.com/Ivett02/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/libro1.png'
      },
      {
        'titulo': 'Material Escolar',
        'subtitulo': 'Todo para el regreso a clases',
        'img': 'https://raw.githubusercontent.com/Ivett02/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/libro2.png'
      },
      {
        'titulo': 'Arte y Dibujo',
        'subtitulo': 'Pinceles y acuarelas',
        'img': 'https://raw.githubusercontent.com/Ivett02/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/libro3.png'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Libreria Ailin el Gallegos 6 J',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 141, 196, 241),
        leading: const Icon(
          Icons.camera_alt,
          color: Colors.black,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Color.fromARGB(255, 212, 14, 14)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Color.fromARGB(255, 255, 234, 50)),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: items.map((item) {
            return Card(
              color: Colors.amber[600],
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(item['img']!),
                  radius: 25,
                ),
                title: Text(
                  item['titulo']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                subtitle: Text(
                  item['subtitulo']!,
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.favorite_border, color: Color.fromARGB(255, 202, 60, 60)),
                  onPressed: () {},
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}