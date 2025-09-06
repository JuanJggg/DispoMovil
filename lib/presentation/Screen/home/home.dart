import 'package:flutter/material.dart';
import 'package:hello/config/router/router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, '/button');
          },
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            ...Routers.routes.map((e) {
              return ListTile(
                leading: Icon(e.icon),
                title: Text(e.title),
                subtitle: Text(e.descripcion),
                onTap: () {
                  Navigator.pushNamed(context, e.patch);
                },
              );
            })
          ],
        ),
      ),
    );
  }
}
