import 'package:flutter/material.dart';

class TextForm extends StatefulWidget {
  const TextForm({super.key});

  @override
  State<TextForm> createState() => _TextFormState();
}

class _TextFormState extends State<TextForm> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  String? _musica;
  bool _favorito =  false;

  void send() {
    print(_nameController.text);
    print(_musica);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        child: Form(
          child: Column(
            key: _formkey,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "digite su nombre soplamonda",
                  icon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 10),

              DropdownButtonFormField<String>(
                value: _musica,
                items: [
                  DropdownMenuItem(value: "Rock", 
                  child: Text("Rock")),
                  DropdownMenuItem(
                    value: "Vallenato",
                    child: Text("Vallenato"),
                  ),
                  DropdownMenuItem(value: "Carranga", 
                  child: Text("Carranga")),
                ],
                decoration: InputDecoration(
                  labelText: "decime tu musica careverga",
                  icon: Icon(Icons.person),
                ),
                onChanged: (value) {
                  setState(() {
                    _musica = value;
                  });
                },
              ),

              const SizedBox(height: 10),
              SwitchListTile(value: _favorito, onChanged: (val) => setState ((){
                _favorito = val;
              }) , title: const Text ("Favorito"),),


              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: send,
                  child: const Text("Send"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
