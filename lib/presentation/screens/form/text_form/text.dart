import 'package:flutter/material.dart';

class FormCompletoScreen extends StatefulWidget {
  const FormCompletoScreen({super.key});

  @override
  State<FormCompletoScreen> createState() => _FormCompletoScreenState();
}

class _FormCompletoScreenState extends State<FormCompletoScreen> {
  final TextEditingController _nameController = TextEditingController();
  String _musica = "";
  bool _favorito = false;

  String _generoMusical = '';
  bool _futbol = false;
  bool _voleibol = false;
  bool _basketball = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.only(bottom: 20),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      " Información personal",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: "Digite su nombre",
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: "Seleccione su música favorita",
                        prefixIcon: Icon(Icons.music_note),
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(value: "Rock", child: Text(" Rock")),
                        DropdownMenuItem(
                          value: "Vallenato",
                          child: Text(" Vallenato"),
                        ),
                        DropdownMenuItem(
                          value: "Carranga",
                          child: Text(" Carranga"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _musica = value ?? "";
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    SwitchListTile(
                      value: _favorito,
                      onChanged: (val) {
                        setState(() {
                          _favorito = val;
                        });
                      },
                      title: const Text("¿Es tu música favorita?"),
                      secondary: const Icon(Icons.favorite, color: Colors.red),
                    ),
                  ],
                ),
              ),
            ),

            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.only(bottom: 20),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Género musical preferido",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                    const SizedBox(height: 16),
                    RadioListTile(
                      title: const Text("Carranga"),
                      value: "Carranga",
                      groupValue: _generoMusical,
                      onChanged: (value) {
                        setState(() {
                          _generoMusical = value ?? "";
                        });
                      },
                    ),
                    RadioListTile(
                      title: const Text("Vallenato"),
                      value: "Vallenato",
                      groupValue: _generoMusical,
                      onChanged: (value) {
                        setState(() {
                          _generoMusical = value ?? "";
                        });
                      },
                    ),
                    RadioListTile(
                      title: const Text("Rock"),
                      value: "Rock",
                      groupValue: _generoMusical,
                      onChanged: (value) {
                        setState(() {
                          _generoMusical = value ?? "";
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.only(bottom: 20),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      " Deportes que practicas",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                    const SizedBox(height: 16),
                    CheckboxListTile(
                      title: const Text(" Fúchibol"),
                      value: _futbol,
                      onChanged: (value) {
                        setState(() {
                          _futbol = value!;
                        });
                      },
                    ),
                    CheckboxListTile(
                      title: const Text(" Voleibol"),
                      value: _voleibol,
                      onChanged: (value) {
                        setState(() {
                          _voleibol = value!;
                        });
                      },
                    ),
                    CheckboxListTile(
                      title: const Text(" Basketball"),
                      value: _basketball,
                      onChanged: (value) {
                        setState(() {
                          _basketball = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.send, color: Colors.white),
                label: const Text(
                  "Enviar Formulario",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
