import 'package:flutter/material.dart';

void main() {
  runApp(DreamsApp());
}

class DreamsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dream Journal',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: DreamListPage(),
    );
  }
}

class Dream {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String mood;
  final List<String> tags;

  Dream({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.mood,
    required this.tags,
  });
}

class DreamListPage extends StatefulWidget {
  @override
  _DreamListPageState createState() => _DreamListPageState();
}

class _DreamListPageState extends State<DreamListPage> {
  final List<Dream> dreams = [
    Dream(
      id: '1',
      title: 'Flying Over Mountains',
      description: 'I was soaring through clouds above snow-capped peaks, feeling completely free and weightless. The air was crisp and I could see for miles in every direction.',
      date: DateTime.now().subtract(Duration(days: 1)),
      mood: 'Peaceful',
      tags: ['flying', 'nature', 'freedom'],
    ),
    Dream(
      id: '2',
      title: 'Talking to My Childhood Pet',
      description: 'My old dog Max came to visit me in my dream. We had a long conversation about life and he told me he was proud of who I\'ve become.',
      date: DateTime.now().subtract(Duration(days: 3)),
      mood: 'Emotional',
      tags: ['pets', 'childhood', 'conversation'],
    ),
    Dream(
      id: '3',
      title: 'Lost in a Library',
      description: 'I was wandering through an endless library with books floating in the air. Each book I touched would show me memories from different periods of my life.',
      date: DateTime.now().subtract(Duration(days: 5)),
      mood: 'Mysterious',
      tags: ['books', 'memories', 'exploration'],
    ),
    Dream(
      id: '4',
      title: 'Time Travel Adventure',
      description: 'I found myself jumping between different time periods, meeting historical figures and witnessing important events throughout history.',
      date: DateTime.now().subtract(Duration(days: 7)),
      mood: 'Exciting',
      tags: ['time travel', 'history', 'adventure'],
    ),
    Dream(
      id: '5',
      title: 'Ocean of Stars',
      description: 'Swimming through space as if it were water, with stars flowing around me like luminous fish. The sensation was both calming and exhilarating.',
      date: DateTime.now().subtract(Duration(days: 10)),
      mood: 'Surreal',
      tags: ['space', 'swimming', 'stars'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dream Journal'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.deepPurple.shade50, Colors.white],
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: dreams.length,
          itemBuilder: (context, index) {
            final dream = dreams[index];
            return Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Hero(
                tag: 'dream-${dream.id}',
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DreamDetailPage(dream: dream),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    dream.title,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.deepPurple.shade800,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: _getMoodColor(dream.mood),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    dream.mood,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Text(
                              _formatDate(dream.date),
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              dream.description,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade800,
                                height: 1.4,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              children: dream.tags.map((tag) => Container(
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.deepPurple.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '#$tag',
                                  style: TextStyle(
                                    color: Colors.deepPurple.shade700,
                                    fontSize: 12,
                                  ),
                                ),
                              )).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add new dream functionality
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Add new dream feature coming soon!')),
          );
        },
        backgroundColor: Colors.deepPurple,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Color _getMoodColor(String mood) {
    switch (mood.toLowerCase()) {
      case 'peaceful':
        return Colors.green;
      case 'emotional':
        return Colors.blue;
      case 'mysterious':
        return Colors.purple;
      case 'exciting':
        return Colors.orange;
      case 'surreal':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;
    
    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference < 7) {
      return '$difference days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

class DreamDetailPage extends StatelessWidget {
  final Dream dream;

  DreamDetailPage({required this.dream});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: Colors.deepPurple,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                dream.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 3,
                      color: Colors.black.withOpacity(0.5),
                    ),
                  ],
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.deepPurple,
                      Colors.deepPurple.shade800,
                    ],
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.3),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Hero(
              tag: 'dream-${dream.id}',
              child: Material(
                color: Colors.transparent,
                child: Container(
                  margin: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              color: Colors.deepPurple,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              _formatDetailDate(dream.date),
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: _getMoodColor(dream.mood),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                dream.mood,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24),
                        Text(
                          'Dream Description',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple.shade800,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          dream.description,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade800,
                            height: 1.6,
                          ),
                        ),
                        SizedBox(height: 24),
                        Text(
                          'Tags',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple.shade800,
                          ),
                        ),
                        SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          children: dream.tags.map((tag) => Container(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple.shade50,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.deepPurple.shade200,
                                width: 1,
                              ),
                            ),
                            child: Text(
                              '#$tag',
                              style: TextStyle(
                                color: Colors.deepPurple.shade700,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getMoodColor(String mood) {
    switch (mood.toLowerCase()) {
      case 'peaceful':
        return Colors.green;
      case 'emotional':
        return Colors.blue;
      case 'mysterious':
        return Colors.purple;
      case 'exciting':
        return Colors.orange;
      case 'surreal':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }

  String _formatDetailDate(DateTime date) {
    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}