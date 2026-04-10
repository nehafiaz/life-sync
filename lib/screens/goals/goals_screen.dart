// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../theme/app_colors.dart';
import '../../models/user_provider.dart';
import '../../models/goal_model.dart';
import '../../services/database_service.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  // Helper to map icon names to IconData
  IconData _getIcon(String key) {
    switch (key) {
      case 'wind': return FeatherIcons.wind;
      case 'droplet': return FeatherIcons.droplet;
      case 'check-circle': return FeatherIcons.checkCircle;
      case 'book-open': return FeatherIcons.bookOpen;
      case 'activity': return FeatherIcons.activity;
      case 'sun': return FeatherIcons.sun;
      case 'moon': return FeatherIcons.moon;
      default: return FeatherIcons.target;
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final userId = userProvider.firebaseUser?.uid;

    return Scaffold(
      backgroundColor: AppColors.softWhite,
      appBar: AppBar(
        title: Text(
          "My Goals",
          style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => _showAddGoalDialog(userId),
            icon: const Icon(FeatherIcons.plus),
          ),
        ],
      ),
      body: userId == null
          ? const Center(child: Text("Please log in to view goals"))
          : StreamBuilder<List<GoalModel>>(
              stream: DatabaseService().getGoals(userId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }

                final goals = snapshot.data ?? [];
                
                // Calculate total progress
                final totalGoals = goals.isEmpty ? 1 : goals.length;
                final avgProgress = goals.isEmpty 
                    ? 0.0 
                    : goals.fold(0.0, (sum, g) => sum + g.progress) / totalGoals;
                final avgPercentage = (avgProgress * 100).toInt();

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Overview Card
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: AppColors.achievementGradient,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.gold.withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppColors.white.withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                FeatherIcons.target,
                                color: AppColors.white,
                                size: 32,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Active Goals",
                                    style: GoogleFonts.outfit(
                                      color: AppColors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "${goals.length} goals in progress",
                                    style: GoogleFonts.inter(
                                      color: AppColors.white.withOpacity(0.95),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "$avgPercentage%",
                              style: GoogleFonts.outfit(
                                color: AppColors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn().scale(),

                      const SizedBox(height: 32),

                      // Goals List
                      Text(
                        "Your Goals",
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkText,
                        ),
                      ).animate().fadeIn(delay: 100.ms),

                      const SizedBox(height: 16),

                      if (goals.isEmpty)
                         Padding(
                           padding: const EdgeInsets.only(top: 20),
                           child: Text(
                             "No goals yet. Add one!",
                             style: GoogleFonts.inter(color: AppColors.lightText),
                           ),
                         )
                      else
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: goals.length,
                          itemBuilder: (context, index) {
                            final goal = goals[index];
                            return _buildGoalCard(goal, index);
                          },
                        ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildGoalCard(GoalModel goal, int index) {
    final color = Color(goal.colorValue);
    final icon = _getIcon(goal.iconKey);

    return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: color.withOpacity(0.3), width: 2),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.15),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              // Progress Circle
              CircularPercentIndicator(
                radius: 35,
                lineWidth: 6,
                percent: goal.progress,
                center: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                progressColor: color,
                backgroundColor: color.withOpacity(0.2),
                circularStrokeCap: CircularStrokeCap.round,
              ),

              const SizedBox(width: 20),

              // Goal Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            goal.title,
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkText,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            goal.category,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: color,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "${goal.current.toInt()} / ${goal.target.toInt()} ${goal.unit}",
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: AppColors.lightText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: goal.progress,
                        backgroundColor: color.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          color,
                        ),
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Increment Button (Quick Update)
              IconButton(
                onPressed: () async {
                   final newCurrent = (goal.current + 1).clamp(0, goal.target);
                   await DatabaseService().updateGoal(goal.userId, goal.id, {'current': newCurrent});
                }, 
                icon: const Icon(FeatherIcons.plusCircle, color: AppColors.lightText)
              )
            ],
          ),
        )
        .animate()
        .fadeIn(delay: (index * 100 + 200).ms)
        .slideX(begin: 0.1, end: 0);
  }

  void _showAddGoalDialog(String? userId) {
    if (userId == null) return;

    final titleController = TextEditingController();
    final targetController = TextEditingController();
    final unitController = TextEditingController();
    String category = 'Personal';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          "Add New Goal",
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: "Goal Title",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: targetController,
                decoration: InputDecoration(
                  labelText: "Target Amount",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: unitController,
                decoration: InputDecoration(
                  labelText: "Unit (e.g., days, books)",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (titleController.text.isEmpty || targetController.text.isEmpty) return;

              final newGoal = GoalModel(
                id: const Uuid().v4(), 
                userId: userId, 
                title: titleController.text.trim(), 
                category: category, 
                current: 0, 
                target: double.tryParse(targetController.text) ?? 10, 
                unit: unitController.text.trim().isEmpty ? 'units' : unitController.text.trim(), 
                colorValue: AppColors.mintGreen.value, 
                iconKey: 'target'
              );

              await DatabaseService().addGoal(newGoal);

              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Goal added!')),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.mintGreen,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text("Add Goal"),
          ),
        ],
      ),
    );
  }
}
