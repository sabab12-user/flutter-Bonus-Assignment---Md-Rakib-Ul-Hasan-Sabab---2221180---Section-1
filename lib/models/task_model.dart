import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  String id;
  String title;
  String description;
  DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  // Convert Task to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'createdAt': Timestamp.fromDate(createdAt),  // DateTime → Timestamp
    };
  }

  // Create Task from Firestore document
  factory Task.fromMap(String id, Map<String, dynamic> map) {
    // Handle both Timestamp and DateTime cases
    DateTime createdAt;
    
    if (map['createdAt'] is Timestamp) {
      createdAt = (map['createdAt'] as Timestamp).toDate();
    } else if (map['createdAt'] is DateTime) {
      createdAt = map['createdAt'] as DateTime;
    } else {
      createdAt = DateTime.now();
    }
    
    return Task(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      createdAt: createdAt,
    );
  }
}