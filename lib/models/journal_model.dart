import 'package:cloud_firestore/cloud_firestore.dart';

class JournalModel {
  final String id;
  final String userId;
  final String content;
  final String prompt;
  final int wordCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  JournalModel({
    required this.id,
    required this.userId,
    required this.content,
    required this.prompt,
    required this.wordCount,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'content': content,
      'prompt': prompt,
      'wordCount': wordCount,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  factory JournalModel.fromMap(Map<String, dynamic> map, String docId) {
    return JournalModel(
      id: docId,
      userId: map['userId'] ?? '',
      content: map['content'] ?? '',
      prompt: map['prompt'] ?? '',
      wordCount: map['wordCount'] ?? 0,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
