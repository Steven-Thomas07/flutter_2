import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Science Fair Exhibition',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        appBarTheme: const AppBarTheme(
          titleTextStyle: TextStyle(color: Colors.blue, fontSize: 20, fontWeight: FontWeight.bold),
          backgroundColor: Colors.white,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'name': 'Electric Circuit', 'price': 200, 'image': 'assets/images/electric.jpg'},
      {'name': 'Greenhouse Effect', 'price': 150, 'image': 'assets/images/greenhouse.jpg'},
      {'name': 'Nuclear Energy Model', 'price': 300, 'image': 'assets/images/nuclear.jpg'},
      {'name': 'Solar Oven', 'price': 180, 'image': 'assets/images/solar.jpg'},
      {'name': 'Thermal Insulation Demo', 'price': 120, 'image': 'assets/images/thermal.jpg'},
      {'name': 'Water Purification', 'price': 140, 'image': 'assets/images/water.jpg'},
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Science Fair Exhibition'),
      ),
      body: Container(
        color: Colors.lightBlue[50],
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: items.map((it) {
            return MyListItem(
              title: it['name'] as String,
              price: it['price'] as int,
              imageUrl: it['image'] as String,
            );
          }).toList(),
        ),
      ),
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
          ],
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

class MyListItem extends StatelessWidget {
  const MyListItem({super.key, required this.title, required this.price, required this.imageUrl});

  final String title;
  final int price;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final priceText = '₹$price.00';

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        leading: Container(
          width: 80,
          height: 80,
          color: Colors.grey[200],
          child: Image.asset(imageUrl, width: 80, height: 80, fit: BoxFit.cover),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(priceText),
        trailing: ElevatedButton(
          onPressed: () {},
          child: const Text('Buy Now'),
        ),
      ),
    );
  }
}

// Details page and advanced formatting removed to keep the code simple and
// aligned with classroom examples. The button is a no-op (onPressed empty)
// as in simple demo apps.
