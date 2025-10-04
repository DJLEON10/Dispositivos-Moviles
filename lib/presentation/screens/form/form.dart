import 'package:flutter/material.dart';
import 'package:demo/presentation/screens/form/radio_screem/radio.dart';
import 'package:demo/presentation/screens/form/text_form/text.dart';
import 'package:demo/config/router/router.dart';


class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {

  int _indicador = 0;

  final List<Widget> _elementos = <Widget> [
    FormCompletoScreen(),
    RadioForm(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Parcial de los Capos"),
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
          BottomNavigationBarItem(icon: Icon(Icons.text_decrease), label: "Formulario"),
          BottomNavigationBarItem(icon: Icon(Icons.abc_rounded), label: "Consumir API")
        ] 
      
      ),


      drawer: Drawer(
        child: ListView(
          children: [
            ...Routers.pages.map((res) {
              return ListTile(
                title: Text(res.title),
                subtitle: Text(res.description),
                leading: Icon(res.icon),
                onTap: () {
                  // 👇 Verificamos si la ruta actual es igual a la del destino
                  if (ModalRoute.of(context)?.settings.name != res.patch) {
                    Navigator.pushNamed(context, res.patch);
                  } else {
                    // 👇 Si ya estamos en la ruta, solo cerramos el drawer
                    Navigator.pop(context);
                  }
                },
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}