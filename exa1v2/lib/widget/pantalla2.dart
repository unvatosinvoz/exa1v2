import 'package:flutter/material.dart';
class Pantalla2 extends StatefulWidget {
  final int cal1;
  final int cal2;
  final int cal3;
  final int cal4;
  
  Pantalla2({
    required this.cal1,
    required this.cal2,
    required this.cal3,
    required this.cal4,
  });


  @override
  State<StatefulWidget> createState(){
    return Otra();
  }
}

class Otra extends State<Pantalla2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Promedio'),
      ),
      body: Center(
        child: Text('El promedio es: ${(widget.cal1 + widget.cal2 + widget.cal3 + widget.cal4) / 4}'),
      ),
    );
  }
}