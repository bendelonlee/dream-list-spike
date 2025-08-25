import 'package:flutter/material.dart';

void main() {
  runApp(const HeroDemoApp());
}

class HeroDemoApp extends StatelessWidget {
  const HeroDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hero Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ItemListScreen(),
    );
  }
}

class ItemListScreen extends StatelessWidget {
  const ItemListScreen({super.key});

  final List<Map<String, dynamic>> items = const [
    {"id": "1", "color": Colors.red, "label": "Red"},
    {"id": "2", "color": Colors.green, "label": "Green"},
    {"id": "3", "color": Colors.blue, "label": "Blue"},
    {"id": "4", "color": Colors.orange, "label": "Orange"},
    {"id": "5", "color": Colors.purple, "label": "Purple"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hero Widget Demo")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            leading: Hero(
              tag: item["id"],
              child: CircleAvatar(
                backgroundColor: item["color"],
                radius: 20,
              ),
            ),
            title: Text(item["label"]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ItemDetailScreen(item: item),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ItemDetailScreen extends StatelessWidget {
  final Map<String, dynamic> item;

  const ItemDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item["label"])),
      body: Center(
        child: Hero(
          tag: item["id"],
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: item["color"],
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
    );
  }
}
