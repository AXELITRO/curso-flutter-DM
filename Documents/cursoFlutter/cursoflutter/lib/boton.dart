
import 'package:cursoflutter/funciones.dart';
import 'package:flutter/material.dart';


class MyButton extends StatefulWidget{
  const MyButton({super.key});

  @override
  State<MyButton> createState() => _MyButtonState();
}
class _MyButtonState extends State<MyButton> {
  int num = 0;
  void ejecutarSuma() {
    setState(() {
      //LLAMADA A LA FUNCIÓN DE LA OTRA CLASE
      num = Funciones.incrementar(num, 5);
    });
  }

  void ejecutarResta() {
    setState(() {
      num = Funciones.decrementar(num, 5);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(64, 13, 115, 128),
      appBar: AppBar(
        title: Center(child: Text('Contador',style: TextStyle(
          fontSize: 40,
        ),)),
        backgroundColor: const Color.fromARGB(255, 30, 91, 119),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 300,
          ),
          Text('$num',style: TextStyle(
            fontSize: 50,
            color: Colors.blue,
          ),),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:20, vertical:20),
            child: Row(
              children: [
                Expanded(
                  child: Center(
                              child: SizedBox(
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
                    onPressed: incrementar, 
                    child: Text('Sumar'),
                    ),
                              ),
                            ),
                ),
            SizedBox(
              height: 20,
              width: 20,
            ),
            Expanded(
              child: Center(
                child: SizedBox(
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
                    onPressed: decrementar, 
                    child: Text('Restar')
                    ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
              width: 20,
            ),
            Expanded(
              child: Center(
                child: SizedBox(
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
                    child: Text('Reiniciar')
                    ),
                ),
              ),
            ),
              ],
            ),
          ),
          
        ],
      ),
    );
  } 

  void imprimir(){
    print('Hola mundo');
  }

  void increment(){
    for(int i = 1; i <= 10; i++){
      int mult = i*5;
      print(mult);
    }
  
  }

  void incrementar() {
    setState(() {
      num += 5;
    });
}
void decrementar(){
  setState(() {
    num-=5;
  });
}
void reiniciar(){
  setState(() {
    num = 0;
  });
}
}