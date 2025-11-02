import 'package:flutter/material.dart';
import 'ui/news_page.dart';
import 'ui/weather_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'API & Networking Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'API & Networking Home'),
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
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _openNewsPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const NewsPage()),
    );
  }

  void _openWeatherPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const WeatherPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('You have pushed the button this many times:'),
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 32),

              // Buttons for navigation
              ElevatedButton.icon(
                onPressed: _openNewsPage,
                icon: const Icon(Icons.article),
                label: const Text('View News (ListView)'),
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _openWeatherPage,
                icon: const Icon(Icons.cloud),
                label: const Text('View Weather (Card)'),
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              ),

              const SizedBox(height: 24),

              // Optional: small note about navigation
              const Text(
                'Tekan tombol di atas untuk membuka halaman News atau Weather.\nTekan tombol + untuk menambah counter.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
