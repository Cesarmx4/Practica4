
import 'dart:math';

import 'package:flutter/material.dart';
import 'dart:math';

import 'package:flutter_application_1/widget/detalles.dart';

class Lista extends StatefulWidget{
  const Lista({super.key});
  @override
  State<StatefulWidget> createState(){
    return Clase();
  }
}

class Item{
  final String clave;
  final String nombre;
  final String correo;
  Item(this.clave, this.nombre, this.correo);
}

class Clase extends State<Lista>{

  TextEditingController nombre = TextEditingController();
  TextEditingController correo = TextEditingController();
  List<Item> items = [];

  void _agregar(){
    setState(() {
      final String n = nombre.text;
      final String c = correo.text;
      int numero = Random().nextInt(100);
      if (n.isNotEmpty && c.isNotEmpty){
        final String clave = numero.toString() + n.substring(0,2).toUpperCase(); //la dos no la cuenta
        print(clave);
        items.add(Item("Clave: $clave", "Nombre: $n", "Correo: $c"));
      }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Colors.red,
          content: Text("Debe llenar los campos"),
        ));
      }
      nombre.clear();
      correo.clear();
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista',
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
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
              
                  TextField(
                    controller: nombre,
                    decoration: InputDecoration(
                      labelText: "Nombre",
                      border: OutlineInputBorder(),
                    ),
                  ),
              
                  SizedBox(height: 10,),

                  TextField(
                    controller: correo,
                    decoration: InputDecoration(
                      labelText: "Correo",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  
                  SizedBox(height: 20,),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed:_agregar,
                      label: Text("Agregar"),
                    ),
                  ),

                  Expanded(
                    child: ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) => Card(
                        child: ListTile(
                          leading: Icon(Icons.airline_seat_individual_suite),
                          title: Text(items[index].clave),
                          subtitle: Column(
                            children: [
                              Text(items[index].nombre),
                              Text(items[index].correo),
                            ],
                          ),
                          trailing: Icon(Icons.arrow_forward), //flechita
                          onTap: () {
                            print(items[index].clave+items[index].nombre+items[index].correo);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Detalles(
                                  clave : items[index].clave,
                                  nombre : items[index].nombre,
                                  correo : items[index].correo,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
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