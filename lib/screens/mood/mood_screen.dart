// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

import '../../theme/app_colors.dart';
import '../../models/user_provider.dart';
import '../../models/mood_model.dart';
import '../../services/database_service.dart';

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  int _selectedMoodIndex = -1;

  final List<Map<String, dynamic>> _moods = [
    {"label": "Low", "color": Colors.redAccent},
    {"label": "Stressed", "color": Colors.orange},
    {"label": "Calm", "color": Colors.blueGrey},
    {"label": "Productive", "color": AppColors.accent},
    {"label": "Positive", "color": AppColors.primary},
  ];

  double stress = 5;
  double anxiety = 5;
  double energy = 5;
  double happiness = 5;

  final TextEditingController reflectionController = TextEditingController();
  bool saving = false;

  @override
  void dispose() {
    reflectionController.dispose();
    super.dispose();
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
              child: const Icon(Icons.mood, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Text(
              "Daily Check-in",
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
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
            ),
          ),
        ),
      ),
      body: userId == null
          ? const Center(child: Text("Please log in to track mood"))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMoodSelector(),
                  const SizedBox(height: 24),
                  _buildSliders(),
                  const SizedBox(height: 20),
                  _buildReflection(),
                  const SizedBox(height: 20),
                  _buildSaveButton(userId),
                  const SizedBox(height: 28),
                  _buildEntriesHeader(),
                  const SizedBox(height: 12),
                  _buildEntriesList(userId),
                ],
              ),
            ),
    );
  }

  // -------------------------
  // MOOD SELECTOR
  // -------------------------
  Widget _buildMoodSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select Today’s Mood",
          style: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.spaceBetween,
          children: List.generate(_moods.length, (i) {
            final isSelected = _selectedMoodIndex == i;

            return GestureDetector(
              onTap: () => setState(() => _selectedMoodIndex = i),
              child: AnimatedContainer(
                duration: 300.ms,
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: isSelected ? _moods[i]["color"] : Colors.white,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black.withOpacity(.04),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color:
                            isSelected ? Colors.white : _moods[i]["color"],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _moods[i]["label"],
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color:
                            isSelected ? Colors.white : AppColors.darkText,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  // -------------------------
  // SLIDERS
  // -------------------------
  Widget _buildSliders() {
    return Column(
      children: [
        _slider("Stress", stress, (v) => setState(() => stress = v)),
        _slider("Anxiety", anxiety, (v) => setState(() => anxiety = v)),
        _slider("Energy", energy, (v) => setState(() => energy = v)),
        _slider("Happiness", happiness, (v) => setState(() => happiness = v)),
      ],
    );
  }

  Widget _slider(String label, double value, Function(double) onChange) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
            Text("${value.toInt()}/10"),
          ],
        ),
        Slider(
          min: 0,
          max: 10,
          divisions: 10,
          value: value,
          activeColor: AppColors.primary,
          onChanged: onChange,
        ),
      ],
    );
  }

  // -------------------------
  // REFLECTION
  // -------------------------
  Widget _buildReflection() {
    return TextField(
      controller: reflectionController,
      maxLines: 4,
      decoration: InputDecoration(
        hintText: "Write about your day...",
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // -------------------------
  // SAVE ENTRY
  // -------------------------
  Widget _buildSaveButton(String userId) {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.accent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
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
        child: InkWell(
          onTap: saving ? null : () => _saveEntry(userId),
          borderRadius: BorderRadius.circular(16),
          child: Center(
            child: saving
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        "Saving...",
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                : Text(
                    "Save Entry",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  void _saveEntry(String userId) async {
    if (_selectedMoodIndex == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a mood first")),
      );
      return;
    }

    setState(() => saving = true);

    try {
      final newMood = MoodModel(
        id: Uuid().v4(),
        userId: userId,
        moodLabel: _moods[_selectedMoodIndex]["label"],
        stressLevel: stress,
        anxietyLevel: anxiety,
        energyLevel: energy,
        happinessLevel: happiness,
        reflection: reflectionController.text.trim(),
        createdAt: DateTime.now(),
      );

      await DatabaseService().addMood(newMood);

      if (!mounted) return;

      setState(() {
        saving = false;
        reflectionController.clear();
        _selectedMoodIndex = -1;
        stress = anxiety = energy = happiness = 5;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mood entry saved!")),
      );
    } catch (e) {
      print("ERROR saving mood: $e");
      if (!mounted) return;
      setState(() => saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to save mood: $e")),
      );
    }
  }

  // -------------------------
  // ENTRIES
  // -------------------------
  Widget _buildEntriesHeader() {
    return Text(
      "Recent History",
      style: GoogleFonts.outfit(
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildEntriesList(String userId) {
    return StreamBuilder<List<MoodModel>>(
      stream: DatabaseService().getMoods(userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return const Center(child: Text("Something went wrong"));
        }

        final entries = snapshot.data ?? [];

        if (entries.isEmpty) {
          return Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              "No entries yet — start your first check-in 😊",
              style: GoogleFonts.inter(color: Colors.grey),
            ),
          );
        }

        return Column(
          children: entries.map((e) {
            final moodConfig = _moods.firstWhere(
              (m) => m["label"] == e.moodLabel,
              orElse: () => {"color": Colors.grey},
            );

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: moodConfig["color"],
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        e.moodLabel,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        DateFormat('MMM d • h:mm a')
                            .format(e.createdAt),
                        style: GoogleFonts.inter(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Stress ${e.stressLevel.toInt()} • Anxiety ${e.anxietyLevel.toInt()} • Energy ${e.energyLevel.toInt()} • Happiness ${e.happinessLevel.toInt()}",
                    style: GoogleFonts.inter(fontSize: 12),
                  ),
                  if (e.reflection.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      e.reflection,
                      style: GoogleFonts.inter(height: 1.3),
                    ),
                  ],
                ],
              ),
            ).animate().fadeIn(duration: 250.ms);
          }).toList(),
        );
      },
    );
  }
}
