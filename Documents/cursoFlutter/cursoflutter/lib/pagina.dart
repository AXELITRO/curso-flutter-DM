
import 'package:flutter/material.dart';

class MiPagina extends StatelessWidget{
  const MiPagina({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Center(child: Text('Prueba1',style: TextStyle(
          color: Colors.white,
          fontSize: 40,
        ),
        )),
      ),
      body: 
      Column(
        children: [
          SizedBox(
            height: 50,
          ),
          SizedBox(
            child: Center(child: Text('Hola mundo',style: TextStyle(
              color: const Color.fromARGB(255, 253, 17, 0),
              fontSize: 30,
            ),)),
          ),
          SizedBox(
            height: 40,
            width: 300,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                side: const BorderSide(
                color: Colors.blue, 
                width: 1.5,
    ),
              ),
            onPressed: (){imprimirHola();}, 
            child: Icon(Icons.add),),
          ),
        ],
      ),
    );
  }
  void imprimirTexto(){
    for(int i = 1;i <= 10;i++){
      print(i);
    }
  }
  void imprimirHola(){
    print('Hola mundo');
  }
  
  

}