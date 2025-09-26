import 'package:flutter/material.dart';
import 'package:exa1v2/widget/pantalla2.dart';

class Pantalla1 extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

class Disenio extends State<Pantalla1> {
  final TextEditingController cal1 = TextEditingController();
  final TextEditingController cal2 = TextEditingController();
  final TextEditingController cal3 = TextEditingController();
  final TextEditingController cal4 = TextEditingController();

  String res = "Sin acción";

  void accion() {
    final int calificacion1 = int.parse(cal1.text);
    final int calificacion2 = int.parse(cal2.text);
    final int calificacion3 = int.parse(cal3.text);
    final int calificacion4 = int.parse(cal4.text);
    setState(() {
      //navigator.pushReplacement( envia datos sin posibilidad de regresar
        Navigator.push(
          context,
          MaterialPageRoute(
          builder:(context) => Pantalla2(
            cal1 : calificacion1,
            cal2: calificacion2,
            cal3 : calificacion3,
            cal4: calificacion4,
          ),
        )
      );
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ), // AppBar
      body: Column(
        children: [
           Expanded(
            flex: 1,
              child: Container(
              color: const Color.fromARGB(255, 255, 30, 30),
              width: double.infinity,
              child: Text(
                'Calificación',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ),
            ),
          Expanded(
            flex: 1,
              child: Container(
                padding: EdgeInsets.only(left: 30, right: 30, top: 25, bottom: 25),
              color: const Color.fromARGB(255, 77, 224, 139),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: accion,
                child: Text('Aceptar'),
              ),
            ),
            ),
                TextField(
                  controller: cal1,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Calificación 1',
                  ),
                ),
        SizedBox(height: 15),
            TextField(
              controller: cal2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Calificación 2',
              ), // InputDecoration
            ), // TextField
        SizedBox(height: 15),
            TextField(
              controller: cal3,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Calificación 3',
              ), // InputDecoration
            ), // TextField
        SizedBox(height: 15),
            TextField(
              controller: cal4,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Calificación 4',
              ), // InputDecoration
            ), // TextField
            SizedBox(height: 15),
        ],         
      ),
    );
  }
}