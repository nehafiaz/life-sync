// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../theme/app_colors.dart';
import '../../models/user_provider.dart';
import '../../models/journal_model.dart';
import '../../services/database_service.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final TextEditingController _controller = TextEditingController();

  String _status = "Draft";
  int _wordCount = 0;

  /// rotating prompts
  final List<String> _prompts = [
    "What is one thing you are grateful for today?",
    "What challenged you today and what did you learn?",
    "What made you smile today?",
    "What is something you want to improve tomorrow?",
  ];

  int _promptIndex = 0;

  String get _currentDate => DateFormat('EEEE, MMMM d').format(DateTime.now());

  @override
  void initState() {
    super.initState();

    _controller.addListener(() {
      final words = _controller.text.trim().isEmpty
          ? 0
          : _controller.text.trim().split(RegExp(r'\s+')).length;

      setState(() {
        _wordCount = words;
        _status = words > 0 ? "Draft" : "Empty";
      });
    });
  }

  void _refreshPrompt() {
    setState(() {
      _promptIndex = (_promptIndex + 1) % _prompts.length;
    });
  }

  Future<void> _saveEntry() async {
    if (_controller.text.trim().isEmpty) return;

    final userProvider = context.read<UserProvider>();
    final userId = userProvider.firebaseUser?.uid;

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You must be logged in to save entries")),
      );
      return;
    }

    setState(() => _status = "Saving...");

    try {
      final newEntry = JournalModel(
        id: const Uuid().v4(),
        userId: userId,
        content: _controller.text.trim(),
        prompt: _prompts[_promptIndex],
        wordCount: _wordCount,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await DatabaseService().addJournalEntry(newEntry);

      if (mounted) {
        setState(() {
          _controller.clear();
          _wordCount = 0;
          _status = "Saved";
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Journal entry saved successfully!")),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _status = "Error");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to save entry: $e")),
        );
      }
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
                gradient: LinearGradient(
                  colors: [AppColors.mintGreen, AppColors.skyBlue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.mintGreen.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(FeatherIcons.bookOpen, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Text(
              "Journal",
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                color: AppColors.darkText,
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.5),
          child: Container(
            height: 1.5,
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DATE
              Text(
                _currentDate,
                style: GoogleFonts.inter(
                  color: AppColors.lightText,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 6),

              Text(
                "What's on your mind?",
                style: Theme.of(context).textTheme.displayMedium,
              ).animate().fadeIn(delay: 150.ms),

              const SizedBox(height: 20),

              // PROMPT BOX
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withOpacity(0.05),
                      AppColors.mintGreen.withOpacity(0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.primary.withOpacity(0.1)),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            FeatherIcons.zap,
                            color: AppColors.primary,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          "Daily Prompt",
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                            letterSpacing: 1,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: _refreshPrompt,
                          icon: const Icon(
                            FeatherIcons.refreshCw,
                            color: AppColors.lightText,
                            size: 18,
                          ),
                          tooltip: "Refresh Prompt",
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _prompts[_promptIndex],
                      style: GoogleFonts.inter(
                        color: AppColors.darkText,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.05, end: 0),

              const SizedBox(height: 24),

              // WRITING AREA
              Container(
                height: 300,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF000000).withOpacity(0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: TextField(
                          controller: _controller,
                          expands: true,
                          maxLines: null,
                          decoration: InputDecoration(
                            hintText: "Start writing here...",
                            hintStyle: GoogleFonts.inter(
                              color: AppColors.lightText.withOpacity(0.5),
                              fontSize: 16,
                            ),
                            border: InputBorder.none,
                          ),
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            height: 1.6,
                            color: AppColors.darkText,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 20,
                        bottom: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.softWhite,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "$_wordCount words",
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.lightText,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 350.ms),

              const SizedBox(height: 20),

              // SAVE BUTTON
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _saveEntry,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkText,
                    foregroundColor: Colors.white,
                    elevation: 5,
                    shadowColor: AppColors.darkText.withOpacity(0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _status == "Saved" ? "Saved Successfully" : "Save Entry",
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (_status != "Saved") ...[
                        const SizedBox(width: 8),
                        const Icon(FeatherIcons.arrowRight, size: 18),
                      ],
                      if (_status == "Saved") ...[
                        const SizedBox(width: 8),
                        const Icon(FeatherIcons.check, size: 18),
                      ],
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 24),

              // JOURNAL HISTORY
              if (userId != null)
                SizedBox(
                  height: 400, // Increased height for better view in scrollable area
                  child: StreamBuilder<List<JournalModel>>(
                    stream: DatabaseService().getJournalEntries(userId),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text("Error: ${snapshot.error}"));
                      }

                      final entries = snapshot.data ?? [];

                      if (entries.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                FeatherIcons.book,
                                size: 40,
                                color: AppColors.lightText.withOpacity(0.3),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                "No entries yet",
                                style: GoogleFonts.inter(
                                  color: AppColors.lightText,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Recent Entries",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: AppColors.darkText,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child: ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: entries.length,
                              itemBuilder: (context, i) {
                                final e = entries[i];
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: AppColors.lightText.withOpacity(0.1),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.03),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: AppColors.mintGreen.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: const Icon(
                                          FeatherIcons.fileText,
                                          color: AppColors.primary,
                                          size: 18,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              DateFormat('MMM d, y • h:mm a')
                                                  .format(e.createdAt),
                                              style: GoogleFonts.inter(
                                                fontSize: 12,
                                                color: AppColors.lightText,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              e.content.split('\n').first,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: GoogleFonts.outfit(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                color: AppColors.darkText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        FeatherIcons.chevronRight,
                                        size: 16,
                                        color: AppColors.lightText,
                                      ),
                                    ],
                                  ),
                                ).animate().fadeIn(
                                  delay: (50 * i).ms,
                                ).slideX(begin: 0.1, end: 0);
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
