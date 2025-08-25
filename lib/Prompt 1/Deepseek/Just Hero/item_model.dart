import 'package:flutter/material.dart';

class Item {
  final String id;
  final String title;
  final String description;
  final Color color;
  final String imageUrl;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.color,
    required this.imageUrl,
  });
}

// Sample data
final List<Item> sampleItems = [
  Item(
    id: '1',
    title: 'Mountain View',
    description: 'Beautiful mountain landscape with snow peaks and clear blue sky. Perfect for nature lovers and photographers.',
    color: Colors.blue,
    imageUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb',
  ),
  Item(
    id: '2',
    title: 'Beach Sunset',
    description: 'Stunning sunset at the beach with golden reflections on the water. A peaceful moment to cherish.',
    color: Colors.orange,
    imageUrl: 'https://images.unsplash.com/photo-1473496169904-658ba7c44d8a',
  ),
  Item(
    id: '3',
    title: 'Forest Path',
    description: 'Mysterious forest path surrounded by tall trees and green vegetation. Great for hiking adventures.',
    color: Colors.green,
    imageUrl: 'https://images.unsplash.com/photo-1448375240586-882707db888b',
  ),
  Item(
    id: '4',
    title: 'City Lights',
    description: 'Vibrant city skyline at night with illuminated buildings and traffic lights. Urban beauty at its finest.',
    color: Colors.purple,
    imageUrl: 'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df',
  ),
  Item(
    id: '5',
    title: 'Desert Dunes',
    description: 'Endless sand dunes in the desert with beautiful patterns created by wind. A mesmerizing natural wonder.',
    color: Colors.yellow,
    imageUrl: 'https://images.unsplash.com/photo-1509316785289-025f5b846b35',
  ),
];