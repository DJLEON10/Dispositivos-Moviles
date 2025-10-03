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
      patch: 'button',
      title: 'Button',
      description: 'pantalla que contiene todos los botones',
      icon: Icons.smart_button,
      context: (context)=>const ButtonScreen(),
    ),
        AppRouter(
      patch: 'card',
      title: 'Card',
      description: 'pantalla  que contiene todos las cards',
      icon: Icons.card_giftcard,
      context: (context)=>const CardScreen(),
    ),
    AppRouter(
      patch: 'card2',
      title: 'Card2',
      description: 'pantalla  que contiene todos las cards',
      icon: Icons.card_giftcard,
      context: (context)=>const CardScreen(),
    ),
    AppRouter(
      patch: 'form', 
      title: 'Form', 
      description: "config del form", 
      icon: Icons.home, 
      context: (context) => const FormScreen()
    ),
    AppRouter(
      patch: 'count_screen', 
      title: 'count', 
      description: "config del count", 
      icon: Icons.home, 
      context: (context) => const CountScreen()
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

    AppRouter(
      patch: 'Codigos Estudiantes', 
      title: 'Codigos de los estudiantes', 
      description: "Codigos de los estudiantes", 
      icon: Icons.verified_user, 
      context: (context) => const CodigoScreen()
    ),
  ];
  static route() => { for (var page in pages) page.patch:page.context};
} 
