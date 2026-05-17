import 'package:cursoflutter/boton.dart';
import 'package:cursoflutter/buttonFuncion.dart';
import 'package:cursoflutter/input.dart';
import 'package:cursoflutter/pagina.dart';
import 'package:cursoflutter/textField.dart';
import 'package:flutter/material.dart';

void main(){
runApp(Prueba1());
}

class Prueba1 extends StatelessWidget{
  const Prueba1({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      home: Textfield(),
      );
  }
}