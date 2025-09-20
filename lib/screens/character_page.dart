import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class CharacterPage extends StatelessWidget {
  final String id;
  const CharacterPage({super.key, required this.id});

  static const String query = r'''
    query Character($id: ID!) {
      character(id: $id) {
        id
        name
        status
        species
        image
        episode {
          id
          name
          episode
        }
      }
    }
  ''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GraphQL: Character Detail')),
      body: Query(
        options: QueryOptions(
          document: gql(query),
          variables: {'id': id},
          fetchPolicy: FetchPolicy.cacheAndNetwork,
        ),
        builder: (result, {fetchMore, refetch}) {
          if (result.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (result.hasException) {
            return Center(child: Text('Error: ${result.exception}'));
          }

          final ch = result.data?['character'];
          if (ch == null) return const Center(child: Text('No data'));

          final episodes = (ch['episode'] as List).cast<Map<String, dynamic>>();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(ch['image'], width: 200),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  ch['name'],
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Text('${ch['species']} • ${ch['status']}'),
                const SizedBox(height: 16),
                Text('Episodes', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                ...episodes.map(
                  (e) => ListTile(
                    dense: true,
                    title: Text(e['name']),
                    subtitle: Text(e['episode']),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
