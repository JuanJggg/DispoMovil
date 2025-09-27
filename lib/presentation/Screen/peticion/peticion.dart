import 'package:flutter/material.dart';
import 'package:hello/helpers/naruto_peticion.dart';
import 'package:hello/model/naruto_character.dart';

class PeticionScreen extends StatelessWidget {
  const PeticionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final peticion = NarutoPeticion();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Peticion"),
      ),
      body: Padding(padding: 
        EdgeInsets.all(8.0),
        child: FutureBuilder(
          future: peticion.getCharacters(),
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListCharacter(characters: snapshot.requireData);
          }),
      ),
    );
  }
}

class ListCharacter extends StatelessWidget {
  final List<NarutoCharacter> characters;
  const ListCharacter({super.key, required this.characters});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}