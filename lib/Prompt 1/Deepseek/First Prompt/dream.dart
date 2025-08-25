class Dream {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String category;
  final bool isLucid;
  final int clarity; // 1-5 scale
  final String emotion;

  Dream({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.category,
    required this.isLucid,
    required this.clarity,
    required this.emotion,
  });

  // Factory method to create a dream from JSON
  factory Dream.fromJson(Map<String, dynamic> json) {
    return Dream(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      date: DateTime.parse(json['date']),
      category: json['category'],
      isLucid: json['isLucid'],
      clarity: json['clarity'],
      emotion: json['emotion'],
    );
  }

  // Convert dream to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'category': category,
      'isLucid': isLucid,
      'clarity': clarity,
      'emotion': emotion,
    };
  }
}

// Sample data
final List<Dream> sampleDreams = [
  Dream(
    id: '1',
    title: 'Flying Over Mountains',
    description: 'I was flying over beautiful snow-capped mountains, feeling completely free and weightless. The air was crisp and clear.',
    date: DateTime.now().subtract(const Duration(days: 1)),
    category: 'Adventure',
    isLucid: true,
    clarity: 4,
    emotion: 'Excited',
  ),
  Dream(
    id: '2',
    title: 'Ocean Exploration',
    description: 'Swimming with colorful fish in a coral reef. Discovered an ancient underwater city with glowing architecture.',
    date: DateTime.now().subtract(const Duration(days: 3)),
    category: 'Exploration',
    isLucid: false,
    clarity: 5,
    emotion: 'Curious',
  ),
  Dream(
    id: '3',
    title: 'Library of Infinite Knowledge',
    description: 'Wandering through an endless library with books that contained all knowledge. Met a wise owl who showed me secret passages.',
    date: DateTime.now().subtract(const Duration(days: 5)),
    category: 'Learning',
    isLucid: true,
    clarity: 3,
    emotion: 'Inspired',
  ),
  Dream(
    id: '4',
    title: 'City in the Clouds',
    description: 'Walking through a city built on clouds, with bridges made of rainbows and buildings that floated gently.',
    date: DateTime.now().subtract(const Duration(days: 7)),
    category: 'Fantasy',
    isLucid: false,
    clarity: 4,
    emotion: 'Peaceful',
  ),
];