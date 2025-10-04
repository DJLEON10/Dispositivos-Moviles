import 'package:demo/config/router/app_router.dart';
import 'package:demo/presentation/screens/screen.dart';
import 'package:flutter/material.dart';

class Routers {
  static final List<AppRouter> pages = [
    AppRouter(
      patch: '/',
      title: 'home',
      description: 'pantalla inicial',
      icon: Icons.home,
      context: (context)=>const HomeScreen(),
    ),
    AppRouter(
      patch: 'form', 
      title: 'Form', 
      description: "config del form", 
      icon: Icons.home, 
      context: (context) => const FormScreen()
    ),
     AppRouter(
      patch: 'peticion_screen', 
      title: 'peticion', 
      description: "config del peticion", 
      icon: Icons.home, 
      context: (context) => const PeticionScreen()
    ),
    AppRouter(
      patch: 'infinity_screen', 
      title: 'infinity', 
      description: "config del peticion", 
      icon: Icons.home, 
      context: (context) => const InfinityScreen()
    ),
  ];
  static route() => { for (var page in pages) page.patch:page.context};
} 
