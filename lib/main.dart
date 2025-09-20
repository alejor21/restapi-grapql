import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'screens/home_page.dart';
import 'services/graphql_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GraphQLService.init(); // prepara el ValueNotifier<GraphQLClient>
  runApp(const RMApp());
}

class RMApp extends StatelessWidget {
  const RMApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Provee el cliente a todo el árbol (requerido por graphql_flutter v5)
    return GraphQLProvider(
      client: GraphQLService.client,
      child: CacheProvider(
        child: MaterialApp(
          title: 'Rick & Morty Explorer',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.green,
          ),
          home: const HomePage(),
        ),
      ),
    );
  }
}
