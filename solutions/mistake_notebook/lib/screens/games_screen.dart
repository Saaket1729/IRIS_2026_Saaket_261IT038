import 'package:material_ui/material_ui.dart';
import '../repositories/game_repository.dart';
import 'replay_screen.dart';

class GamesScreen extends StatefulWidget {
  const GamesScreen({super.key});

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  final repo = GameRepository();
  final controller = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> load() async {
    final username = controller.text.trim();
    if (username.isEmpty || loading) return;
    setState(() => loading = true);
    try {
      await repo.refresh(username);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Could not load games. Check your connection.\n$e')));
      }
    }
    if (mounted) setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final games = repo.cached();
    return Scaffold(
      appBar: AppBar(title: const Text('Mistake Notebook')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: controller,
            onSubmitted: (_) => load(),
            decoration: InputDecoration(
              labelText: 'Lichess username',
              suffixIcon: IconButton(
                  icon: const Icon(Icons.download), onPressed: load),
            ),
          ),
        ),
        if (loading) const LinearProgressIndicator(),
        Expanded(
          child: games.isEmpty
              ? const Center(child: Text('No saved games yet'))
              : ListView.builder(
                  itemCount: games.length,
                  itemBuilder: (context, i) {
                    final g = games[i];
                    return ListTile(
                      title: Text('${g.white} vs ${g.black}'),
                      subtitle: Text('Winner: ${g.winner}'),
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => ReplayScreen(pgn: g.pgn))),
                    );
                  },
                ),
        ),
      ]),
    );
  }
}