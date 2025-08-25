import 'package:flutter/material.dart';
import 'item_model.dart';
import 'item_list_screen.dart';
import 'item_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hero Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const ItemListScreen(),
      routes: {
        // out of context
        // '/detail': (context) => const ItemDetailScreen(),
      },
    );
  }
}