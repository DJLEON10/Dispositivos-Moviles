import 'package:demo/config/router/router.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("  Parcial de los capos "),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: ListView(
          children: [
            const ListTile(
              title: Text("192144 - Daniel Leon"),
            ),
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/daniel.jpg',
              width: 500,
              height: 500,
              fit: BoxFit.contain, // 👈 muestra toda la imagen sin recortar
            ),
            const ListTile(
              
              title: Text("192141 - Joseph Arevalo"),
            ),
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/joseph.jpg',
              width: 500,
              height: 500,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),

      drawer: Drawer(child: ListView(
      children: [ 
        ...Routers.pages.map( (res){
        return ListTile(
          title: Text(res.title),
          subtitle: Text(res.description),
          onTap: (){
            Navigator.pushNamed(context, res.patch);
          },
          leading: Icon(res.icon),
        );
      }).toList()
      
      ],
      
      
      )),
    );
  }
}
