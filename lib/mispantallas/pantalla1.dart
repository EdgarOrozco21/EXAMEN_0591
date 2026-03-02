import 'package:flutter/material.dart';

class Pantalla1 extends StatelessWidget {
  const Pantalla1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],

      appBar: AppBar(
        backgroundColor: Colors.blue,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),

          onPressed: () {
            Navigator.pushNamed(context, "/");
          },
        ),

        title: const Text("COURSE"),

        actions: const [Icon(Icons.menu), SizedBox(width: 10)],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // IMAGEN
            Container(
              height: 200,

              width: 300,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),

              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),

                child: Image.network(
                  "https://raw.githubusercontent.com/EdgarOrozco21/imagenes-para-flutter-6-j-11-02-26/refs/heads/main/imagen1.png",

                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TITULO
            const Text(
              "ENGLISH B1",

              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text("Profesor: Jessica A.", style: TextStyle(fontSize: 16)),

            const SizedBox(height: 5),

            const Text("Duración: 70 horas", style: TextStyle(fontSize: 16)),

            const SizedBox(height: 20),

            // LECCION 1
            leccion(
              "01 Introducción",

              "Aprenderás los conceptos básicos del idioma inglés, pronunciación y saludos comunes.",
            ),

            // LECCION 2
            leccion(
              "02 Presentación",

              "Podrás presentarte correctamente, decir tu nombre, edad y nacionalidad.",
            ),

            // LECCION 3
            leccion(
              "03 Conversación",

              "Aprenderás a mantener conversaciones sencillas en diferentes situaciones.",
            ),

            const SizedBox(height: 20),

            // BOTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,

                foregroundColor: Colors.blue,

                padding: const EdgeInsets.symmetric(
                  horizontal: 30,

                  vertical: 10,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              onPressed: () {
                Navigator.pushNamed(context, "/german");
              },

              child: const Text("GO GERMAN"),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget leccion(titulo, descripcion) {
    return Container(
      margin: const EdgeInsets.all(10),

      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(10),
      ),

      child: Row(
        children: [
          const Icon(Icons.play_circle_fill, size: 40, color: Colors.blue),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  titulo,

                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                Text(descripcion),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
