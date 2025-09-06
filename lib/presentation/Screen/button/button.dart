import 'package:flutter/material.dart';

class ButtonScreep extends StatelessWidget {
  const ButtonScreep({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Botones'),
        backgroundColor: Colors.red,
      ),
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric( vertical: 10, horizontal: 20),
          child: Wrap(
            spacing: 20.0,
            runSpacing: 20.0,
            children: [
              ElevatedButton(
                onPressed: () { Navigator.pop(context); },
                child: const Text('Button uno'),
              ),
              ElevatedButton(
                onPressed: null,
                child: const Text('Button dos'),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                label: const Text('Agregar'),
                icon: const Icon(Icons.add),
              ),
              FilledButton(
                onPressed: () {},
                child: const Text('Boton tres'),
              ),
              FilledButton(
                onPressed: null,
                child: const Text('Boton cuatro'),
              ),
              FilledButton.icon(
                onPressed: () {},
                label: const Text('Boton cinco'),
                icon: const Icon(Icons.add_alarm),
              ),
              OutlinedButton(
                onPressed: () {},
                child: const Text('Boton seis'),
              ),
              OutlinedButton(
                onPressed: null,
                child: const Text('Boton siete'),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                label: const Text('Boton ocho'),
                icon: const Icon(Icons.add_alert),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('Boton nueve'),
              ),
              TextButton(
                onPressed: null,
                child: const Text('Boton diez'),
              ),
              TextButton.icon(
                onPressed: () {},
                label: const Text('Boton once'),
                icon: const Icon(Icons.add),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.add),
                color: Colors.white,
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.red),
                ),
              ),
              IconButton(
                onPressed: null,
                icon: const Icon(Icons.add),
                color: Colors.white,
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.green),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.remove),
                color: Colors.white,
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.blue),
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}
