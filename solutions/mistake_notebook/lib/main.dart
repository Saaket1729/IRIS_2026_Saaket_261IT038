import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:material_ui/material_ui.dart';
import 'services/game_replay.dart';
import 'services/lichess_api.dart';

void main() => runApp(const MaterialApp(home: ReplayScreen()));

class ReplayScreen extends StatefulWidget {
  const ReplayScreen({super.key});

  @override
  State<ReplayScreen> createState() => _ReplayScreenState();
}

class _ReplayScreenState extends State<ReplayScreen> {
  List<String> fens = [];
  int index = 0;
  String? error;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final pgn = await LichessApi().fetchLatestPgn('DrNykterstein');
      if (!mounted) return;
      setState(() => fens = fensFromPgn(pgn));
    } catch (e) {
      if (!mounted) return;
      setState(() => error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mistake Notebook')),
      body: error != null
          ? Center(child: Text(error!))
          : fens.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : Column(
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