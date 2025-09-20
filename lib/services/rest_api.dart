import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class RestApi {
  static const String _base = 'https://rickandmortyapi.com/api';

  /// REST: lista de personajes (paginado)
  static Future<List<Character>> fetchCharacters({int page = 1}) async {
    final uri = Uri.parse('$_base/character?page=$page');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('Error REST ${res.statusCode}');
    }

    final data = json.decode(res.body) as Map<String, dynamic>;
    final results = (data['results'] as List).cast<Map<String, dynamic>>();
    return results.map(Character.fromJson).toList();
  }
}
