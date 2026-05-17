import 'package:flutter/material.dart';

class Input extends StatefulWidget{
  const Input({super.key});

  @override
  State<Input> createState() => _InputState();
}

class _InputState extends State<Input> {
  //Controlador para el textField
  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 100,
            ),
            Text('Ingrese su nombre:',style: TextStyle(
              fontSize: 18,
            ),),
            SizedBox(
              height: 10,
            ),
            SizedBox(
              width: 200,
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Nombre',
                  hintText: 'Ingrese su nombre completo',
                ),
                onChanged: (text){
                  print('Texto ingresado $text');
                },
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(onPressed: (){
              print('Nombre completo: ${_controller.text}');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Hola ${_controller.text}'))
              );
            },
          child: Text('Mostrar nombre')),
          ],
        ),
      ),    
    );
  }
}