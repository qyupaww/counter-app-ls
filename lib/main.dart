import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  SharedPreferences? _pref;
  int _counter = 0;

  @override
  void initState() {
    super.initState();
    _initPreferences();
  }

  Future<SharedPreferences> _getPreferences() async =>
      await SharedPreferences.getInstance();

  void _initPreferences() async {
    _pref = await _getPreferences();
    int? storageCounter = _pref?.getInt('counter') ?? 0;
    setState(() {
      _counter = storageCounter;
    });
  }

  void _incrementCounter() async {
    _pref ?? await _getPreferences();
    int? counter = (_pref?.getInt('counter') ?? 0) + 1;
    await _pref?.setInt('counter', counter);
    setState(() {
      _counter = counter;
    });
  }

  void _resetCounter() async {
    _pref ??= await _getPreferences();
    await _pref?.remove('counter');
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 60),
            TextButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all<Color>(Colors.green),
                minimumSize: WidgetStateProperty.all<Size>(const Size(250, 30)),
              ),
              onPressed: _incrementCounter,
              child: Text(
                "Add",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 8),
            TextButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all<Color>(Colors.pink),
                minimumSize: WidgetStateProperty.all<Size>(const Size(250, 30)),
              ),
              onPressed: _resetCounter,
              child: Text(
                "Reset",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
