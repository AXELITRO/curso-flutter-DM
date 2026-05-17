import 'package:flutter/material.dart';

class Textfield extends StatefulWidget{
  const Textfield({super.key});

  @override
  State<Textfield> createState() => _TextfieldState();
}

class _TextfieldState extends State<Textfield> {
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
              fontSize: 20,
            ),),
            SizedBox(
              height: 10,
            ),
            SizedBox(
              width: 300,
              child: TextField(
                controller: _controller,
                style: TextStyle(color: Colors.orange),
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red,width: 5)
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue,width: 2)
                  ),
                  labelText: 'Nombre',
                  labelStyle: TextStyle(color: Colors.blue),
                  hintText: 'Ingrese su nombre completo'
                ),
                onChanged: (text){
                  print('Texto ingresado: $text');
                },
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(onPressed: (){
              print('Nombre completo: ${_controller.text}');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Hola ${_controller.text}!'))
              );
            }, 
            child: Text('Mostrar nombre'))
          ],
        ),
      ),
    );
  }
}