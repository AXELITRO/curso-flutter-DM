import 'package:flutter/material.dart';

class Buttonfuncion extends StatefulWidget{
      const Buttonfuncion({super.key});

  @override
  State<Buttonfuncion> createState() => _ButtonfuncionState();
}
int num = 0;
class _ButtonfuncionState extends State<Buttonfuncion> {
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 350,
          ),
          Text('$num',
          style: TextStyle(
            fontSize: 50,
          ),),
          Center(
            child: SizedBox(
              height: 50,
              width: 200,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  side: BorderSide(
                    color: Colors.black,
                    width: 2.5,
                  )
                ),
              onPressed: aumentar,
              child: Text('Aumentar')),
            ),
          ),
          SizedBox(
            height: 30
          ),
          Center(
            child: SizedBox(
              height: 50,
              width: 200,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  side: BorderSide(
                    color: Colors.black,
                    width: 2.5,
                  )
                ),
              onPressed: disminuir,
              child: Text('Disminuir')),
            ),
          ),
          SizedBox(
            height: 30
          ),
          Center(
            child: SizedBox(
              height: 50,
              width: 200,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  side: BorderSide(
                    color: Colors.black,
                    width: 2.5,
                  )
                ),
              onPressed: reiniciar,
              child: Text('Reiniciar')),
            ),
          ),
        ],
      ),
    );
  }

  void imprimir(){
    print('Hola mundo');
  }
  void aumentar(){
    setState(() {
      num ++;
    });
  }
  void disminuir(){
    setState(() {
      num --;
    });
}
void reiniciar(){
    setState(() {
      num =0;
    });
}
}