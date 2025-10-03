
import 'package:demo/config/router/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:demo/config/router/router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:demo/presentation/providers/count_provider.dart';



void main(){
  runApp(ProviderScope(child:MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
     final state = ref.watch(themeprovider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: Routers.route(),
      theme: AppTheme(dark :state , selectColor: 2).gettheme() ,

    );
  }
}