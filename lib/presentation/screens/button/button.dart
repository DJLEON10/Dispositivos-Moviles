import 'package:flutter/material.dart';

class ButtonScreen extends StatelessWidget {
  const ButtonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("button screens"),
        backgroundColor: Colors.red,
      ),
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Wrap(
            spacing: 20.0,
            runSpacing: 10.0,
            children: [
              ElevatedButton(onPressed: () {
                Navigator.pop(context);
              }, child: Text("undime aca")),
              ElevatedButton(onPressed: null, child: Text("disabled")),
              ElevatedButton.icon(
                onPressed: () {},
                label: Text("with icon"),
                icon: Icon(Icons.access_alarm_outlined),
              ),
              FilledButton(onPressed: () {}, child: Text("filled")),
              FilledButton(onPressed: null, child: Text("filled")),
              FilledButton.icon(
                onPressed: () {},
                label: Text("filled icon"),
                icon: Icon(Icons.access_alarms_sharp),
              ),
              OutlinedButton(onPressed: () {}, child: Text("outline")),
              OutlinedButton(onPressed: null, child: Text("filled")),
              OutlinedButton.icon(
                onPressed: () {},
                label: Text("outline icon"),
                icon: Icon(Icons.access_alarms_sharp),
              ),
              TextButton(onPressed: () {}, child: Text("hola")),
              TextButton(onPressed: null, child: Text("filled")),
              TextButton.icon(
                onPressed: () {},
                label: Text("tect icon"),
                icon: Icon(Icons.access_alarms_sharp),
              ),
              IconButton(onPressed: (){}, icon: Icon(Icons.airline_seat_recline_normal_outlined),
              style: ButtonStyle(backgroundColor: MaterialStateProperty.all(Colors.amber),
              iconColor: WidgetStatePropertyAll(const Color.fromARGB(66, 241, 5, 5))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
