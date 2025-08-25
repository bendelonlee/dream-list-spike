import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hero Widget Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: ItemListScreen(),
    );
  }
}

class Item {
  final int id;
  final String title;
  final String description;
  final Color color;
  final IconData icon;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.color,
    required this.icon,
  });
}

class ItemListScreen extends StatelessWidget {
  final List<Item> items = [
    Item(
      id: 1,
      title: 'Beautiful Mountains',
      description: 'Majestic peaks reaching towards the sky with snow-capped summits and breathtaking views that inspire wanderlust.',
      color: Colors.green,
      icon: Icons.landscape,
    ),
    Item(
      id: 2,
      title: 'Ocean Waves',
      description: 'The rhythmic dance of ocean waves against the shore, creating a symphony of nature\'s most peaceful sounds.',
      color: Colors.blue,
      icon: Icons.waves,
    ),
    Item(
      id: 3,
      title: 'City Lights',
      description: 'Urban landscapes illuminated by countless lights, showcasing the vibrant energy of metropolitan life.',
      color: Colors.purple,
      icon: Icons.location_city,
    ),
    Item(
      id: 4,
      title: 'Forest Path',
      description: 'Winding trails through ancient forests where sunlight filters through canopies of emerald leaves.',
      color: Colors.brown,
      icon: Icons.park,
    ),
    Item(
      id: 5,
      title: 'Desert Sunset',
      description: 'Golden hour in the desert with warm sand dunes painted in hues of orange, pink, and crimson.',
      color: Colors.orange,
      icon: Icons.wb_sunny,
    ),
    Item(
      id: 6,
      title: 'Starry Night',
      description: 'A canvas of midnight blue dotted with countless stars, showcasing the infinite beauty of our universe.',
      color: Colors.indigo,
      icon: Icons.star,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hero Widget Demo'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: Hero(
                tag: 'icon_${item.id}',
                child: CircleAvatar(
                  backgroundColor: item.color,
                  radius: 25,
                  child: Icon(
                    item.icon,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
              title: Hero(
                tag: 'title_${item.id}',
                child: Material(
                  type: MaterialType.transparency,
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              subtitle: Text(
                item.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey[600]),
              ),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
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
        },
      ),
    );
  }
}

class ItemDetailScreen extends StatelessWidget {
  final Item item;

  const ItemDetailScreen({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Item Details'),
        backgroundColor: item.color,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Hero(
                tag: 'icon_${item.id}',
                child: CircleAvatar(
                  backgroundColor: item.color,
                  radius: 60,
                  child: Icon(
                    item.icon,
                    color: Colors.white,
                    size: 64,
                  ),
                ),
              ),
            ),
            SizedBox(height: 32),
            Hero(
              tag: 'title_${item.id}',
              child: Material(
                type: MaterialType.transparency,
                child: Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Description',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: item.color,
              ),
            ),
            SizedBox(height: 12),
            Text(
              item.description,
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 32),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: item.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: item.color.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: item.color),
                      SizedBox(width: 8),
                      Text(
                        'Item Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: item.color,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    'ID: ${item.id}',
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Category: Nature & Landscapes',
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Added: ${DateTime.now().toString().split(' ')[0]}',
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: item.color,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Back to List',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}