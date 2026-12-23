import 'package:dartchess/dartchess.dart';

List<String> fensFromPgn(String pgn) {
  final game = PgnGame.parsePgn(pgn);
  Position position = PgnGame.startingPosition(game.headers);
  final fens = [position.fen];

  for (final node in game.moves.mainline()) {
    final move = position.parseSan(node.san);
    if (move == null) break;
    position = position.play(move);
    fens.add(position.fen);
  }
  return fens;
}

