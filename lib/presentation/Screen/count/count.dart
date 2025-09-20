import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello/presentation/providers/count_provider.dart';

class ContadorScreen extends ConsumerWidget {
  const ContadorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nombre = ref.watch(nombreProvider);
    final count = ref.watch(countProvider);
    final dark = ref.watch(modoOscuroProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter and theme"),
        actions: [
          SizedBox(width: 50,),
          FloatingActionButton(onPressed: () {
            ref.read(modoOscuroProvider.notifier).state = !ref.read(modoOscuroProvider);
          },child:  Icon(!dark ? Icons.dark_mode : Icons.light_mode)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(nombre),
              Text("Hola contador"),
              Text("clicks: $count"),
              FloatingActionButton(onPressed: () {
                ref.read(countProvider.notifier).state++;
              }, child: Icon(Icons.plus_one)),
              FloatingActionButton(onPressed: () {
                ref.read(countProvider.notifier).state--;
              }, child: Icon(Icons.exposure_neg_1)),
            ],
          ),
        ),
      ),
    );
  }
}