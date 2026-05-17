import 'package:cursoflutter/navigator_Interfaces/interfaz1.dart';
import 'package:flutter/material.dart';

void main(){
runApp(MiPrueba());
}
class MiPrueba extends StatelessWidget {
  const MiPrueba({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      home: PrimeraInterfaz(),
    );
  }
}