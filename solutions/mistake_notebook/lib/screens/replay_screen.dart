import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:material_ui/material_ui.dart';
import '../services/game_replay.dart';

class ReplayScreen extends StatefulWidget {
  const ReplayScreen({super.key, required this.pgn});

  final String pgn;

  @override
  State<ReplayScreen> createState() => _ReplayScreenState();
}

class _ReplayScreenState extends State<ReplayScreen> {
  late final List<String> fens = fensFromPgn(widget.pgn);
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Replay')),
      body: Column(
        children: [
          StaticChessboard(
            size: MediaQuery.of(context).size.width,
            orientation: Side.white,
            fen: fens[index],
          ),
          Text('Move $index of ${fens.length - 1}'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: index > 0 ? () => setState(() => index--) : null,
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: index < fens.length - 1
                    ? () => setState(() => index++)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}