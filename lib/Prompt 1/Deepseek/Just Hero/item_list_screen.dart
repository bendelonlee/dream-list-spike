import 'package:flutter/material.dart';
import 'item_model.dart';
import 'item_detail_screen.dart';

class ItemListScreen extends StatelessWidget {
  const ItemListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hero Demo - Items List'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: sampleItems.length,
        itemBuilder: (context, index) {
          final item = sampleItems[index];
          return _buildListItem(context, item);
        },
      ),
    );
  }

  Widget _buildListItem(BuildContext context, Item item) {
    return Card(
      margin: const EdgeInsets.all(8),
      elevation: 2,
      child: ListTile(
        leading: Hero(
          tag: 'image-${item.id}',
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: item.color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
              image: const DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1506744038136-46273834b3fb'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        title: Hero(
          tag: 'title-${item.id}',
          child: Material(
            type: MaterialType.transparency,
            child: Text(
              item.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
        subtitle: Text(
          item.description.substring(0, 50) + '...',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Hero(
          tag: 'icon-${item.id}',
          child: const Icon(Icons.arrow_forward_ios, size: 16),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ItemDetailScreen(item: item),
            ),
          );
        },
      ),
    );
  }
}