

import 'package:flutter/material.dart';

class Detalles extends StatefulWidget{
  final String clave;
  final String nombre;
  final String correo;
  const Detalles({super.key, required this.clave, required this.nombre, required this.correo});
  @override
  State<StatefulWidget> createState(){
    return Clase();
  }
}

class Clase extends State<Detalles>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisSize: MainAxisSize.max, //sirve para que el contenido se expanda
                mainAxisAlignment: MainAxisAlignment.start, //sirve para que el contenido se alinee a la izquierda
                crossAxisAlignment: CrossAxisAlignment.center, //sirve para que el contenido se alinee al centro
                children: [

                  Expanded(
                    flex: 2,
                    child: Column(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Informacion",style: TextStyle(fontSize: 30),),
                        SizedBox(height: 10,),
                        Center(
                          child: CircleAvatar(
                            backgroundImage: NetworkImage("https://marketplace.canva.com/FaoS8/MAErepFaoS8/1/tl/canva-person-icon-MAErepFaoS8.png"),
                            radius: 75,                           
                          ),
                        ),
                      ],
                    ),
                  ),


                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("${widget.clave}",
                          style: TextStyle(
                            fontSize: 30,
                          ),
                        ),
                        Text("${widget.nombre}",
                          style: TextStyle(
                            fontSize: 30,
                          ),
                        ),
                        Text("${widget.correo}",
                          style: TextStyle(
                            fontSize: 30,
                          ),
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}