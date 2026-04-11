import 'dart:convert';

class EventModel {
  final String id;
  final String title;
  final String description;
  final String location;
  final String imageUrl;
  final List<String> gallery;
  final DateTime date;
  final String tag;
  final bool isPublished;
  final bool isCompleted;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.imageUrl,
    this.gallery = const [],
    required this.date,
    required this.tag,
    this.isPublished = false,
    this.isCompleted = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location': location,
      'imageUrl': imageUrl,
      'gallery': jsonEncode(gallery),
      'date': date.toIso8601String(),
      'tag': tag,
      'isPublished': isPublished ? 1 : 0,
      'isCompleted': isCompleted ? 1 : 0,
    };
  }

  factory EventModel.fromMap(Map<String, dynamic> map) {
    return EventModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      location: map['location'],
      imageUrl: map['imageUrl'],
      gallery: List<String>.from(jsonDecode(map['gallery'])),
      date: DateTime.parse(map['date']),
      tag: map['tag'],
      isPublished: map['isPublished'] == 1,
      isCompleted: map['isCompleted'] == 1,
    );
  }

  EventModel copyWith({
    String? id,
    String? title,
    String? description,
    String? location,
    String? imageUrl,
    List<String>? gallery,
    DateTime? date,
    String? tag,
    bool? isPublished,
    bool? isCompleted,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      imageUrl: imageUrl ?? this.imageUrl,
      gallery: gallery ?? this.gallery,
      date: date ?? this.date,
      tag: tag ?? this.tag,
      isPublished: isPublished ?? this.isPublished,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
