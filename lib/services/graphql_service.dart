import 'package:flutter/foundation.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLService {
  // v5 usa ValueNotifier<GraphQLClient>
  static late ValueNotifier<GraphQLClient> client;

  static Future<void> init() async {
    final httpLink = HttpLink('https://rickandmortyapi.com/graphql');

    client = ValueNotifier(
      GraphQLClient(
        link: httpLink,
        cache: GraphQLCache(store: InMemoryStore()),
      ),
    );
  }
}
