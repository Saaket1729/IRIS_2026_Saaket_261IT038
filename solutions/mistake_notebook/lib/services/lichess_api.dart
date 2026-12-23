import 'dart:convert';
import 'package:http/http.dart' as http;

class LichessApi {
  Future<String> fetchLatestPgn(String username) async {
    final uri = Uri.https('lichess.org', '/api/games/user/$username', {
      'max': '1',
      'pgnInJson': 'true',
    });

    final response = await http.get(
      uri,
      headers: {'Accept': 'application/x-ndjson'},
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 404) throw Exception('User not found');
    if (response.statusCode == 429) throw Exception('Rate limited, wait a minute');
    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }

    final body = utf8.decode(response.bodyBytes).trim();
    if (body.isEmpty) throw Exception('No games found');

    final json = jsonDecode(body.split('\n').first) as Map<String, dynamic>;
    final pgn = json['pgn'] as String?;
    if (pgn == null) throw Exception('Game has no moves');
    return pgn;
  }
}
