import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/journal_model.dart';
import '../models/goal_model.dart';
import '../models/habit_model.dart';
import '../models/mood_model.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Singleton pattern
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  /// ================= JOURNAL OPERATIONS =================

  Future<void> addJournalEntry(JournalModel journal) async {
    await _firestore
        .collection('users')
        .doc(journal.userId)
        .collection('journal')
        .doc(journal.id)
        .set(journal.toMap());
  }

  Stream<List<JournalModel>> getJournalEntries(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('journal')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => JournalModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  Future<void> updateJournalEntry(
    String userId,
    String journalId,
    Map<String, dynamic> data,
  ) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('journal')
        .doc(journalId)
        .update(data);
  }

  Future<void> deleteJournalEntry(String userId, String journalId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('journal')
        .doc(journalId)
        .delete();
  }

  /// ================= MOOD OPERATIONS =================

  Future<void> addMood(MoodModel mood) async {
    await _firestore
        .collection('users')
        .doc(mood.userId)
        .collection('moods')
        .doc(mood.id)
        .set(mood.toMap());
  }

  Stream<List<MoodModel>> getMoods(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('moods')
        .snapshots()
        .map((snapshot) {
          final moods = snapshot.docs
              .map((doc) => MoodModel.fromMap(doc.data(), doc.id))
              .toList();

          moods.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return moods;
        });
  }

  Future<void> deleteMood(String userId, String moodId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('moods')
        .doc(moodId)
        .delete();
  }

  /// ================= GOAL OPERATIONS =================

  Future<void> addGoal(GoalModel goal) async {
    await _firestore
        .collection('users')
        .doc(goal.userId)
        .collection('goals')
        .doc(goal.id)
        .set(goal.toMap());
  }

  Stream<List<GoalModel>> getGoals(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('goals')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => GoalModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  Future<void> updateGoal(
    String userId,
    String goalId,
    Map<String, dynamic> data,
  ) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('goals')
        .doc(goalId)
        .update(data);
  }

  Future<void> deleteGoal(String userId, String goalId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('goals')
        .doc(goalId)
        .delete();
  }

  /// ================= HABIT OPERATIONS =================

  Future<void> addHabit(HabitModel habit) async {
    await _firestore
        .collection('users')
        .doc(habit.userId)
        .collection('habits')
        .doc(habit.id)
        .set(habit.toMap());
  }

  Stream<List<HabitModel>> getHabits(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('habits')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => HabitModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  Future<void> toggleHabitCompletion(
    String userId,
    String habitId,
    bool isCompleted,
    DateTime date,
  ) async {
    final docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('habits')
        .doc(habitId);

    final normalizedDate = HabitModel.normalizeDate(date);

    if (isCompleted) {
      await docRef.update({
        'completedDates':
            FieldValue.arrayUnion([Timestamp.fromDate(normalizedDate)]),
      });
    } else {
      await docRef.update({
        'completedDates':
            FieldValue.arrayRemove([Timestamp.fromDate(normalizedDate)]),
      });
    }
  }

  Future<void> deleteHabit(String userId, String habitId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('habits')
        .doc(habitId)
        .delete();
  }
}
