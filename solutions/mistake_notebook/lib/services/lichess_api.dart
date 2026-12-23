import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cached_game.dart';

class LichessApi {
  Future<List<CachedGame>> fetchGames(String username) async {
    final uri = Uri.https('lichess.org', '/api/games/user/$username',
        {'max': '20', 'pgnInJson': 'true'});
    final response = await http.get(uri, headers: {
      'Accept': 'application/x-ndjson'
    }).timeout(const Duration(seconds: 20));

    if (response.statusCode == 404) throw Exception('User not found');
    if (response.statusCode == 429) throw Exception('Rate limited, wait a minute');
    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }

    return utf8
        .decode(response.bodyBytes)
        .split('\n')
        .where((line) => line.trim().isNotEmpty)
        .map((line) => CachedGame.fromJson(jsonDecode(line), username))
        .toList();
  }
}