// ignore_for_file: deprecated_member_use, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../theme/app_colors.dart';
import '../../models/user_provider.dart';
import '../../models/habit_model.dart';
import '../../services/database_service.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  IconData _getIcon(String iconCode) {
    switch (iconCode) {
      case 'sun': return FeatherIcons.sun;
      case 'book': return FeatherIcons.book;
      case 'droplet': return FeatherIcons.droplet;
      case 'activity': return FeatherIcons.activity;
      case 'moon': return FeatherIcons.moon;
      case 'coffee': return FeatherIcons.coffee;
      default: return FeatherIcons.checkCircle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final userId = userProvider.firebaseUser?.uid;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(FeatherIcons.checkCircle, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Text(
              "My Habits",
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                color: AppColors.darkText,
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.mintGreen.withValues(alpha: 0.1),
                  AppColors.skyBlue.withValues(alpha: 0.1),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.accent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.25),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(28),
          child: InkWell(
            onTap: () => _showAddHabitModal(context, userId),
            borderRadius: BorderRadius.circular(28),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(FeatherIcons.plus, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    "New Habit",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: userId == null
          ? const Center(child: Text("Please log in to view habits"))
          : Column(
              children: [
                // Calendar Strip
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: 7,
                    itemBuilder: (context, index) {
                      final date = DateTime.now().add(Duration(days: index));
                      final isToday = index == 0;
                      return Container(
                        width: 60,
                        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                        decoration: BoxDecoration(
                          color: isToday ? AppColors.primary : AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            if (isToday)
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              DateFormat('E').format(date),
                              style: GoogleFonts.inter(
                                color: isToday ? AppColors.darkText : AppColors.lightText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              DateFormat('d').format(date),
                              style: GoogleFonts.outfit(
                                color: isToday ? AppColors.darkText : AppColors.darkText,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.1, end: 0);
                    },
                  ),
                ),

                Expanded(
                  child: StreamBuilder<List<HabitModel>>(
                    stream: DatabaseService().getHabits(userId),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text("Error: ${snapshot.error}"));
                      }

                      final habits = snapshot.data ?? [];

                      if (habits.isEmpty) {
                        return Center(
                          child: Text(
                            "No habits yet. Add one!",
                            style: GoogleFonts.inter(color: AppColors.lightText),
                          ),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.all(24),
                        itemCount: habits.length,
                        itemBuilder: (context, index) {
                          final habit = habits[index];
                          final isCompleted = habit.isCompletedToday;
                          
                          return Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.lavender.withOpacity(0.2),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              leading: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.lavender.withOpacity(0.3),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(_getIcon(habit.iconKey), color: AppColors.darkText),
                              ),
                              title: Text(
                                habit.title,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  decoration: isCompleted ? TextDecoration.lineThrough : null,
                                  color: isCompleted ? AppColors.lightText : AppColors.darkText,
                                ),
                              ),
                              subtitle: Text(
                                habit.time,
                                style: GoogleFonts.inter(
                                  color: AppColors.lightText,
                                  fontSize: 12,
                                ),
                              ),
                              trailing: Checkbox(
                                value: isCompleted,
                                activeColor: AppColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                onChanged: (val) async {
                                  // Toggle completion for today
                                  await DatabaseService().toggleHabitCompletion(
                                    userId, 
                                    habit.id, 
                                    val ?? false, 
                                    DateTime.now()
                                  );
                                },
                              ),
                              onLongPress: () {
                                // Optional: Delete habit
                                _showDeleteDialog(userId, habit.id);
                              },
                            ),
                          ).animate().fadeIn(delay: (index * 100 + 200).ms).slideY(begin: 0.1, end: 0);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  void _showDeleteDialog(String userId, String habitId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Habit"),
        content: const Text("Are you sure you want to delete this habit?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await DatabaseService().deleteHabit(userId, habitId);
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showAddHabitModal(BuildContext context, String? userId) {
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please login first")));
      return;
    }

    final titleController = TextEditingController();
    final timeController = TextEditingController();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.lightText.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Create New Habit",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Habit Name",
                prefixIcon: const Icon(FeatherIcons.activity),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: timeController,
              decoration: InputDecoration(
                labelText: "Time (e.g. 7:00 AM)",
                prefixIcon: const Icon(FeatherIcons.clock),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (titleController.text.isNotEmpty) {
                    final newHabit = HabitModel(
                      id: const Uuid().v4(),
                      userId: userId,
                      title: titleController.text.trim(),
                      time: timeController.text.trim().isEmpty ? 'Anytime' : timeController.text.trim(),
                      iconKey: 'activity', // could add icon picker later
                      completedDates: []
                    );

                    await DatabaseService().addHabit(newHabit);
                    
                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  }
                },
                child: const Text("Create Habit"),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).viewInsets.bottom + 24),
          ],
        ),
      ),
    );
  }
}
