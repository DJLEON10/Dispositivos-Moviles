import 'package:flutter/material.dart';

void main(){
  runApp(CardScreen());
}

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(child: Text("Hola card"),),
    );
  }
}