import 'package:flutter/material.dart';
import '../services/rest_api.dart';
import '../models/character.dart';
import 'character_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Character>> _future;

  @override
  void initState() {
    super.initState();
    _future = RestApi.fetchCharacters(page: 1); // simple: primera página
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('REST: Characters')),
      body: FutureBuilder<List<Character>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('Error: ${snap.error}'));
          }
          final items = snap.data ?? [];

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, i) {
              final c = items[i];
              return ListTile(
                leading: CircleAvatar(backgroundImage: NetworkImage(c.image)),
                title: Text(c.name),
                subtitle: Text('ID: ${c.id}'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CharacterPage(id: c.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
