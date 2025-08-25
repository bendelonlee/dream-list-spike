import 'package:flutter/material.dart';
import 'dream.dart';
import 'dream_detail.dart';

class DreamListScreen extends StatelessWidget {
  const DreamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Dream Journal'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: sampleDreams.length,
        itemBuilder: (context, index) {
          final dream = sampleDreams[index];
          return _buildDreamCard(context, dream);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new dream functionality
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Add new dream feature coming soon!')),
          );
        },
        backgroundColor: Colors.purple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildDreamCard(BuildContext context, Dream dream) {
    return Hero(
      tag: 'dream-${dream.id}',
      child: Card(
        margin: const EdgeInsets.all(8.0),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DreamDetailScreen(dream: dream),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        dream.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Chip(
                      label: Text(
                        dream.category,
                        style: const TextStyle(fontSize: 12, color: Colors.white),
                      ),
                      backgroundColor: Colors.purple,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  dream.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      '${dream.date.day}/${dream.date.month}/${dream.date.year}',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                    const Spacer(),
                    if (dream.isLucid)
                      Chip(
                        label: const Text(
                          'Lucid',
                          style: TextStyle(fontSize: 10, color: Colors.white),
                        ),
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}