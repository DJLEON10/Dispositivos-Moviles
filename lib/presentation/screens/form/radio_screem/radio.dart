import 'package:flutter/material.dart';


class RadioForm extends StatefulWidget {
  const RadioForm ({super.key});

  @override
  State<RadioForm> createState() => _RadioFormState();
}

class _RadioFormState extends State<RadioForm> {
  String _generoMusical = 'Carranga';
  bool _futbol = false ;
    bool _voleibol = false ;
  bool _basketball = false ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(      body: Padding(padding: EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("seleccione un genero musical"),
        RadioListTile (
          title: Text("Carranga"),
          value: "Carranga",
        groupValue: _generoMusical,
        onChanged: (value){
          setState(() {
            _generoMusical=value ?? "";
          });
        },),
        RadioListTile (
          title: Text("Vallenato"),
          value: "Vallenato",
        groupValue: _generoMusical,
        onChanged: (value){
          setState(() {
            _generoMusical=value ?? "";
          });
        },),
        const Text("Checkbox"),
 CheckboxListTile(
            title: const Text("Fútbol"),
            value: _futbol,
            onChanged: (value) {
              setState(() {
                _futbol = value!;
              });
            },
          ),
          CheckboxListTile(
            title: const Text("Voleibol"),
            value: _voleibol,
            onChanged: (value) {
              setState(() {
                _voleibol = value!;
              });
            },
          ),
          CheckboxListTile(
            title: const Text("Basketball"),
            value: _basketball,
            onChanged: (value) {
              setState(() {
                _basketball = value!;
              });
            },
          ),
      ],
    ),),
    );
  }
}