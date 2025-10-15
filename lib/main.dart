import 'package:flutter/material.dart';

void main() {
  runApp(PetAdoptionApp());
}

class PetAdoptionApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Adoption',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: PetListScreen(),
    );
  }
}

class PetListScreen extends StatelessWidget {
  final List<Map<String, String>> pets = [
    {'name': 'Buddy', 'type': 'Dog'},
    {'name': 'Mittens', 'type': 'Cat'},
    {'name': 'Chirpy', 'type': 'Bird'},
    {'name': 'Nemo', 'type': 'Fish'},
  ];

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Adopt a Pet')),
      body: ListView.builder(
        itemCount: pets.length,
        itemBuilder: (context, index) {
          final pet = pets[index];
          final name = pet['name']!;
          final type = pet['type']!;

          return ListTile(
            leading: Icon(Icons.pets, color: Colors.teal),
            title: Text(name),
            subtitle: Text(type),
            trailing: ElevatedButton(
              child: Text('Adopt'),
              onPressed: () {
                _showSnackBar(context, 'You adopted $name!');
              },
            ),
            onTap: () {
              _showSnackBar(context, 'You selected $name – $type.');
            },
          );
        },
      ),
    );
  }
}
