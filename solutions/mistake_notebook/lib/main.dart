import 'package:material_ui/material_ui.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'hive/hive_registrar.g.dart';
import 'models/cached_game.dart';
import 'screens/games_screen.dart';

Future<void> main() async {
  await Hive.initFlutter();
  Hive.registerAdapters();
  await Hive.openBox<CachedGame>('games');
  runApp(const MaterialApp(home: GamesScreen()));
}