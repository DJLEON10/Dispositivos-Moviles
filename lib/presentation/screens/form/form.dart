import 'package:flutter/material.dart';
import 'package:demo/presentation/screens/form/radio_screem/radio.dart';
import 'package:demo/presentation/screens/form/text_form/text.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {

  int _indicador = 0;

  final List<Widget> _elementos = <Widget> [
    TextForm(),
    RadioForm(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("hola text"),
      ),
      body: _elementos[_indicador],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indicador,
        onTap: (value){
          setState(() {
            _indicador = value;
          });
        },
        items:[
          BottomNavigationBarItem(icon: Icon(Icons.text_decrease), label: "Text"),
          BottomNavigationBarItem(icon: Icon(Icons.abc_rounded), label: "Radio")
        ] 
      
      ),
    );
  }
}