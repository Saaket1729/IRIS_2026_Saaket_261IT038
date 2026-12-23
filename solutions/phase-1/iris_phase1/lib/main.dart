import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
   runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IRIS Flutter App',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const Part3Screen(),
    );
  }
}

class Part3Screen extends StatefulWidget {
  const Part3Screen({super.key});

  @override
  State<Part3Screen> createState() => _Part3ScreenState();
}

class _Part3ScreenState extends State<Part3Screen> {
  // Controllers read/clear what the user typed in each TextField.
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  String _echoText = '';
  List<String> _names = [];

  static const String _namesKey = 'saved_names';

  @override
  void initState() {
    super.initState();
    _loadNames(); // restore names saved in a previous run
  }

  @override
  void dispose() {
    _inputController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  // ---------- Feature 1: input + button ----------
  void _showInput() {
    setState(() {
      _echoText = _inputController.text.trim();
    });
  }

  // ---------- Feature 3: name storage ----------
  Future<void> _loadNames() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _names = prefs.getStringList(_namesKey) ?? [];
    });
  }

  Future<void> _saveName() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final updated = [..._names, name];
    await prefs.setStringList(_namesKey, updated);

    setState(() => _names = updated);
    _nameController.clear();
  }

  void _showNamesDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Stored names'),
        content: SizedBox(
          width: double.maxFinite,
          child: _names.isEmpty
              ? const Text('No names stored yet.')
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: _names.length,
                  itemBuilder: (_, i) => ListTile(
                    leading: Text('${i + 1}'),
                    title: Text(_names[i]),
                  ),
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('IRIS Phase 1')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ----- Feature 1 -----
            const Text('1. Input & button',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _inputController,
              decoration: const InputDecoration(
                labelText: 'Type something',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _showInput, child: const Text('Show')),
            if (_echoText.isNotEmpty) Text('You typed: $_echoText'),
            const Divider(height: 32),

            // ----- Feature 2: images -----
            const Text('2. Images',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Local asset:'),
            Image.asset(
              'assets/images/local.png',
              height: 150,
              errorBuilder: (context, error, stack) =>
                  const Text('Could not load local image'),
            ),
            const SizedBox(height: 12),
            const Text('Network image:'),
            Image.network(
              'https://picsum.photos/400/250',
              height: 150,
              // Shows a spinner while bytes are still arriving.
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const SizedBox(
                  height: 150,
                  child: Center(child: CircularProgressIndicator()),
                );
              },
              // Shows a message if there is no internet / bad URL.
              errorBuilder: (context, error, stack) =>
                  const Text('Could not load network image'),
            ),
            const Divider(height: 32),

            // ----- Feature 3 -----
            const Text('3. Name storage',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _saveName(), // keyboard "done" also saves
            ),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _saveName, child: const Text('Save name')),
            OutlinedButton(
              onPressed: _showNamesDialog,
              child: const Text('Show all names'),
            ),
          ],
        ),
      ),
    );
  }
}