import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class Dream {
  final String? title;
  final String? imageUrl;
  final List<Map<String, dynamic>> metadata;

  Dream({this.title, this.imageUrl, required this.metadata});

  Map<String, dynamic> toJson() => {
        'title': title,
        'imageUrl': imageUrl,
        'metadata': metadata,
      };

  factory Dream.fromJson(Map<String, dynamic> json) => Dream(
        title: json['title'],
        imageUrl: json['imageUrl'],
        metadata: List<Map<String, dynamic>>.from(
          (json['metadata'] as List).map((e) => Map<String, dynamic>.from(e)),
        ),
      );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dream List',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: DreamListScreen(),
    );
  }
}

class DreamListScreen extends StatefulWidget {
  @override
  _DreamListScreenState createState() => _DreamListScreenState();
}

class _DreamListScreenState extends State<DreamListScreen> {
  List<Dream> dreams = [];

  @override
  void initState() {
    super.initState();
    _loadDreams();
  }

  Future<void> _loadDreams() async {
    final prefs = await SharedPreferences.getInstance();
    final dreamsJson = prefs.getStringList('dreams') ?? [];
    setState(() {
      dreams = dreamsJson.map((d) => Dream.fromJson(jsonDecode(d))).toList();
    });
  }

  Future<void> _saveDreams() async {
    final prefs = await SharedPreferences.getInstance();
    final dreamsJson = dreams.map((d) => jsonEncode(d.toJson())).toList();
    await prefs.setStringList('dreams', dreamsJson);
  }

  void _addDream(Dream dream) {
    setState(() {
      dreams.add(dream);
    });
    _saveDreams();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dream List')),
      body: ListView.builder(
        itemCount: dreams.length,
        itemBuilder: (context, index) {
          final dream = dreams[index];
          return ListTile(
            leading: Hero(
              tag: 'dream-$index',
              child: dream.imageUrl != null
                  ? ClipOval(
                      child: Image.network(dream.imageUrl!, width: 40, height: 40, fit: BoxFit.cover),
                    )
                  : CircleAvatar(child: Icon(Icons.nightlight_round)),
            ),
            title: Text(dream.title ?? 'Untitled Dream'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DreamDetailScreen(dream: dream, index: index),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final newDream = await Navigator.push<Dream>(
            context,
            MaterialPageRoute(builder: (_) => CreateDreamScreen()),
          );
          if (newDream != null) {
            _addDream(newDream);
          }
        },
      ),
    );
  }
}

class DreamDetailScreen extends StatelessWidget {
  final Dream dream;
  final int index;

  DreamDetailScreen({required this.dream, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(dream.title ?? 'Untitled Dream')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Hero(
              tag: 'dream-$index',
              child: dream.imageUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(dream.imageUrl!, height: 200, fit: BoxFit.cover),
                    )
                  : Icon(Icons.nightlight_round, size: 120),
            ),
            SizedBox(height: 20),
            ...dream.metadata.map((field) => Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(field["fieldName"] ?? "Unknown"),
                    subtitle: Text("Type: ${field["type"]}"),
                    trailing: Text("${field["value"]}"),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class CreateDreamScreen extends StatefulWidget {
  @override
  _CreateDreamScreenState createState() => _CreateDreamScreenState();
}

class _CreateDreamScreenState extends State<CreateDreamScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _rememberFirstController = TextEditingController();
  double _lucidity = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Dream')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: _imageUrlController,
              decoration: InputDecoration(labelText: 'Image URL'),
            ),
            SizedBox(height: 20),
            Text('Lucidity: ${_lucidity.round()}'),
            Slider(
              value: _lucidity,
              min: 0,
              max: 10,
              divisions: 10,
              label: _lucidity.round().toString(),
              onChanged: (val) {
                setState(() {
                  _lucidity = val;
                });
              },
            ),
            TextField(
              controller: _rememberFirstController,
              decoration: InputDecoration(labelText: 'What you remember first'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Save Dream'),
              onPressed: () {
                final newDream = Dream(
                  title: _titleController.text.isNotEmpty ? _titleController.text : null,
                  imageUrl: _imageUrlController.text.isNotEmpty ? _imageUrlController.text : null,
                  metadata: [
                    {"fieldName": "Lucidity", "type": "range", "value": _lucidity.round()},
                    {"fieldName": "What you remember first", "type": "text", "value": _rememberFirstController.text},
                  ],
                );
                Navigator.pop(context, newDream);
              },
            )
          ],
        ),
      ),
    );
  }
}
