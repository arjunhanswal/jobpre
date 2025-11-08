import 'package:flutter/material.dart';

class Course {
  final String title;
  final String emoji;
  final String color;
  final String description;
  final String fileName;

  Course({
    required this.title,
    required this.emoji,
    required this.color,
    required this.description,
    required this.fileName,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      title: json['title'] ?? '',
      emoji: json['emoji'] ?? '',
      color: json['color'] ?? 'blue',
      description: json['description'] ?? '',
      fileName: json['fileName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'emoji': emoji,
      'color': color,
      'description': description,
      'fileName': fileName,
    };
  }
}
