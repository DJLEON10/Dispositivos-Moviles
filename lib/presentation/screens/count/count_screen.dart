import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:demo/presentation/providers/count_provider.dart';

class CountScreen extends ConsumerWidget {
  const CountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nombresss = ref.watch(nombre);
    final count = ref.watch(countprovider);
    final state = ref.watch(themeprovider);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("$nombresss"),
              Text(" hola contador "),
              Text("clicks : $count"),
              FloatingActionButton(
                onPressed: () {
                  ref.read(countprovider.notifier).update((res) {
                    res = res + 2;
                    return res;
                  });
                },

                child: Icon(Icons.account_balance_wallet),
              ),
              FloatingActionButton(
                onPressed: () {
                  ref.read(countprovider.notifier).update((res) {
                    res = res - 2;
                    return res;
                  });
                },

                child: Icon(Icons.account_balance_wallet),
              ),
              FloatingActionButton(
                onPressed: () {
                  ref.read(themeprovider.notifier).update((res) => !res);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
