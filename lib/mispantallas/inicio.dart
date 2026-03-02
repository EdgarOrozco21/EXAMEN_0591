import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {

const Inicio({super.key});

@override
Widget build(BuildContext context) {

return Scaffold(

backgroundColor: Colors.blue[50],

appBar: AppBar(

backgroundColor: Colors.blue,

title: const Text("Hello David!"),

actions: const [

Icon(Icons.menu),

SizedBox(width: 10)

],

),

body: SingleChildScrollView(

child: Column(

children: [

const SizedBox(height: 20),

Padding(

padding: const EdgeInsets.all(10),

child: Container(

height: 40,

decoration: BoxDecoration(

color: Colors.white,

borderRadius: BorderRadius.circular(20),

),

),

),

const Align(

alignment: Alignment.centerLeft,

child: Padding(

padding: EdgeInsets.all(10),

child: Text(

"Courses",

style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),

),

),

),

Row(

mainAxisAlignment: MainAxisAlignment.spaceEvenly,

children: [

cursoCard(

context,

"ENGLISH B1",

"https://raw.githubusercontent.com/EdgarOrozco21/imagenes-para-flutter-6-j-11-02-26/refs/heads/main/imagen1.png",

"/english"

),

cursoCard(

context,

"FRENCH B2",

"https://raw.githubusercontent.com/EdgarOrozco21/imagenes-para-flutter-6-j-11-02-26/refs/heads/main/imagen2.jfif",

"/english"

),

],

),

const Align(

alignment: Alignment.centerLeft,

child: Padding(

padding: EdgeInsets.all(10),

child: Text(

"Popular channels",

style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),

),

),

),

Row(

mainAxisAlignment: MainAxisAlignment.spaceEvenly,

children: [

cursoCard(

context,

"EASY GERMAN",

"https://raw.githubusercontent.com/EdgarOrozco21/imagenes-para-flutter-6-j-11-02-26/refs/heads/main/imagen3.jfif",

"/german"

),

cursoCard(

context,

"RUSSIAN",

"https://raw.githubusercontent.com/EdgarOrozco21/imagenes-para-flutter-6-j-11-02-26/refs/heads/main/imagen4.jfif",

"/german"

),

],

),

],

),

),

);

}

Widget cursoCard(context,texto,imagen,ruta){

return GestureDetector(

onTap: (){

Navigator.pushNamed(context,ruta);

},

child: Container(

width:150,

height:180,

decoration: BoxDecoration(

color: Colors.green[100],

borderRadius: BorderRadius.circular(20),

),

child: Column(

children: [

Container(

height:110,

width:150,

decoration: BoxDecoration(

borderRadius: BorderRadius.circular(20),

),

child: ClipRRect(

borderRadius: BorderRadius.circular(20),

child: Image.network(

imagen,

fit: BoxFit.cover,

),

),

),

const SizedBox(height:10),

Text(texto)

],

),

),

);

}

}