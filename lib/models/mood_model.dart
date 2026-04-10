import 'package:cloud_firestore/cloud_firestore.dart';

class MoodModel {
  final String id;
  final String userId;
  final String moodLabel;
  final double stressLevel;
  final double anxietyLevel;
  final double energyLevel;
  final double happinessLevel;
  final String reflection;
  final DateTime createdAt;

  MoodModel({
    required this.id,
    required this.userId,
    required this.moodLabel,
    required this.stressLevel,
    required this.anxietyLevel,
    required this.energyLevel,
    required this.happinessLevel,
    required this.reflection,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'moodLabel': moodLabel,
      'stressLevel': stressLevel,
      'anxietyLevel': anxietyLevel,
      'energyLevel': energyLevel,
      'happinessLevel': happinessLevel,
      'reflection': reflection,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory MoodModel.fromMap(Map<String, dynamic> map, String docId) {
    return MoodModel(
      id: docId,
      userId: map['userId'] ?? '',
      moodLabel: map['moodLabel'] ?? '',
      stressLevel: (map['stressLevel'] ?? 0).toDouble(),
      anxietyLevel: (map['anxietyLevel'] ?? 0).toDouble(),
      energyLevel: (map['energyLevel'] ?? 0).toDouble(),
      happinessLevel: (map['happinessLevel'] ?? 0).toDouble(),
      reflection: map['reflection'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
