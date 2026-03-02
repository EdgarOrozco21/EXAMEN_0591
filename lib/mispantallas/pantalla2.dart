import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],

      appBar: AppBar(
        backgroundColor: Colors.blue,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),

          onPressed: () {
            Navigator.pushNamed(context, "/english");
          },
        ),

        title: const Text("CHANNEL"),

        actions: const [Icon(Icons.menu), SizedBox(width: 10)],
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: 320,

            margin: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(15),
            ),

            child: Column(
              children: [
                const SizedBox(height: 10),

                // IMAGEN
                Container(
                  height: 180,

                  width: 300,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),

                    child: Image.network(
                      "https://raw.githubusercontent.com/EdgarOrozco21/imagenes-para-flutter-6-j-11-02-26/refs/heads/main/imagen3.jfif",

                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // TITULO
                const Text(
                  "EASY GERMAN",

                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                // CONTROLES AUDIO
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    IconButton(
                      onPressed: () {},

                      icon: const Icon(Icons.fast_rewind),
                    ),

                    IconButton(
                      onPressed: () {},

                      icon: const Icon(
                        Icons.play_circle_fill,

                        size: 40,

                        color: Colors.green,
                      ),
                    ),

                    IconButton(
                      onPressed: () {},

                      icon: const Icon(Icons.fast_forward),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // TRANSCRIPTION
                const Align(
                  alignment: Alignment.centerLeft,

                  child: Padding(
                    padding: EdgeInsets.all(10),

                    child: Text(
                      "Transcripción",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,

                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),

                  child: Text(
                    "En esta lección aprenderás a escuchar y comprender conversaciones básicas en alemán, mejorando tu pronunciación.",
                  ),
                ),

                const SizedBox(height: 15),

                // COMMENTS
                const Align(
                  alignment: Alignment.centerLeft,

                  child: Padding(
                    padding: EdgeInsets.all(10),

                    child: Text(
                      "Comentarios",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,

                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),

                  child: Text(
                    "Practica diariamente para mejorar tu fluidez y comprensión del idioma alemán.",
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
