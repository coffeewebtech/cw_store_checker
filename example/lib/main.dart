import 'package:material_ui/material_ui.dart';
import 'package:cw_store_checker/cw_store_checker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Source? _source;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final source = await CwStoreChecker.getSource;
      if (!mounted) return;
      setState(() {
        _source = source;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('cw_store_checker example')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Source: ${_source ?? '…'}'),
              if (_error != null) Text('Error: $_error'),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _load, child: const Text('Refresh')),
            ],
          ),
        ),
      ),
    );
  }
}
