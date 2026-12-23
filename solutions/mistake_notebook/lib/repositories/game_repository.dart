import 'package:hive_ce/hive_ce.dart';
import '../models/cached_game.dart';
import '../services/lichess_api.dart';

class GameRepository {
  Box<CachedGame> get box => Hive.box<CachedGame>('games');

  List<CachedGame> cached() =>
      box.values.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  Future<void> refresh(String username) async {
    final games = await LichessApi().fetchGames(username);
    if (games.isEmpty) throw Exception('No games found');
    await box.putAll({for (final g in games) g.id: g});
  }
}