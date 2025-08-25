import 'package:flutter/material.dart';
import 'dream.dart';
import 'dream_detail.dart';
import 'dream_list.dart';

void main() {
  runApp(const DreamApp());
}

class DreamApp extends StatelessWidget {
  const DreamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dream Journal',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: const DreamListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}