import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Card"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              elevation: 1.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Card 1"),
              ),
            ),
            Card(
              elevation: 3.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(15.0)),
                side: BorderSide(color: Colors.red, width: 2.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Card 2"),
              ),
            ),
            Card(
              color: Colors.blue,
              elevation: 5.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20.0)),
                side: BorderSide(color: Colors.white, width: 2.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Card 3"),
              ),
            ),
            Card(
              elevation: 8.0,
              child: Stack(
                children: [
                  Image.network(
                    "https://picsum.photos/id/10/200/300",
                    height: 350,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                  Text("Hola"),
                ]
              ),
            )
          ],
        ),
      )
    );
  }
}
