
import 'package:flutter/material.dart';

class PrimeraInterfaz extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(66, 15, 85, 90),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 26, 138, 146),
        title: Row(
          mainAxisAlignment:MainAxisAlignment.center,
          children: [
          Icon(Icons.favorite,color: Colors.red,size: 40,),
          Text('MyHeart',style: TextStyle(
            fontSize: 45,
            color: Colors.white,
          ),)
        ],),
      ),
      body: 
      Center(
        child: Column(
          children: [
            SizedBox(
              height: 60,
            ),
            Card(
                color: Colors.white,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                ),
                child: Padding(padding: EdgeInsets.all(16.8),
                child: SizedBox(
                  width: 200,
                  child: Row(
                    children: [
                      Icon(Icons.favorite,size:40,color: const Color.fromARGB(255, 214, 13, 13),),
                      Text('120 lpm',style: TextStyle(
                        color: const Color.fromARGB(255, 214, 13, 13),fontSize: 40
                      ),),
                    ],
                  ),
                ),
                ),
              ),
              SizedBox(
              height: 60,
            ),
            /* Center(child: IconButton(onPressed: (){}, 
            icon: Icon(Icons.add,size: 100,color: const Color.fromARGB(255, 26, 138, 146),))), */
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 26, 138, 146),
                backgroundColor: const Color.fromARGB(255, 248, 248, 248),
              ),
              onPressed: (){}, 
              child: SizedBox( 
              width: 100,
              child: Row(
                children: [
                  Icon(Icons.add,size: 20,),
                  Text('Añadir',style: TextStyle(fontSize: 20),)],)
                  ),
              ),
          ],
        ),
      ),
    );
  }
}