// ignore_for_file: avoid_print
import 'package:dartchess/dartchess.dart';
import 'package:mistake_notebook/services/lichess_api.dart';

Future<void> main(List<String> args) async {
  final pgn = await LichessApi().fetchLatestPgn(args.first);
  final game = PgnGame.parsePgn(pgn);
  Position position = PgnGame.startingPosition(game.headers);

  for (final node in game.moves.mainline()) {
    final move = position.parseSan(node.san);
    if (move == null) break;
    position = position.play(move);
    print('${node.san}  ->  ${position.fen}');
  }
}

