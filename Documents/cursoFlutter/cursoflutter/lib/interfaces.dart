
import 'package:flutter/material.dart';

class MyPage extends StatelessWidget{
  const MyPage({super.key});
  
  @override
  Widget build(Object context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App de prueba'),
        backgroundColor: Colors.blue,
        
      ),
      body: Column(
        children: [
          SizedBox(
            height: 20,
          ),
          SizedBox(
            child: Center(child: Text('Esto es un texto en una caja',
            style: TextStyle(
              color: Colors.green,
              fontSize: 20,
            ),)),
          )
        ],
      ),
    );
  }
  
}