import 'package:cloud_firestore/cloud_firestore.dart';

class HabitModel {
  final String id;
  final String userId;
  final String title;
  final String time;
  final String iconKey; // e.g., 'sun', 'book'
  final List<DateTime> completedDates;

  HabitModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.time,
    required this.iconKey,
    required this.completedDates,
  });

  // Helper to normalize date to midnight
  static DateTime normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  // Check if habit is completed specifically on a given day
  bool isCompletedOn(DateTime date) {
    return completedDates.any((d) => 
      d.year == date.year && 
      d.month == date.month && 
      d.day == date.day
    );
  }

  bool get isCompletedToday => isCompletedOn(DateTime.now());

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'time': time,
      'iconKey': iconKey,
      'completedDates': completedDates.map((e) => Timestamp.fromDate(e)).toList(),
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory HabitModel.fromMap(Map<String, dynamic> map, String docId) {
    final List<dynamic> dates = map['completedDates'] ?? [];
    return HabitModel(
      id: docId,
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      time: map['time'] ?? '',
      iconKey: map['iconKey'] ?? 'activity',
      completedDates: dates.map((e) => (e as Timestamp).toDate()).toList(),
    );
  }
}
