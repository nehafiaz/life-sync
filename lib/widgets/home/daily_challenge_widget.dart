import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class DailyChallengeWidget extends StatefulWidget {
  const DailyChallengeWidget({super.key});

  @override
  State<DailyChallengeWidget> createState() => _DailyChallengeWidgetState();
}

class _DailyChallengeWidgetState extends State<DailyChallengeWidget> {
  bool _isCompleted = false;

  final List<Map<String, dynamic>> _challenges = [
    {
      'title': '10-Minute Walk',
      'description': 'Take a refreshing 10-minute walk outside',
      'icon': FeatherIcons.activity,
      'color': AppColors.mintGreen,
    },
    {
      'title': 'Gratitude Journal',
      'description': 'Write down 3 things you\'re grateful for',
      'icon': FeatherIcons.heart,
      'color': AppColors.coral,
    },
    {
      'title': 'Deep Breathing',
      'description': 'Practice 5 minutes of deep breathing',
      'icon': FeatherIcons.wind,
      'color': AppColors.skyBlue,
    },
    {
      'title': 'Healthy Snack',
      'description': 'Choose a nutritious snack today',
      'icon': FeatherIcons.coffee,
      'color': AppColors.peach,
    },
  ];

  late Map<String, dynamic> _todayChallenge;

  @override
  void initState() {
    super.initState();
    // In a real app, this would be based on the date
    _todayChallenge = _challenges[DateTime.now().day % _challenges.length];
  }

  void _toggleComplete() {
    setState(() {
      _isCompleted = !_isCompleted;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: _todayChallenge['color'].withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: _todayChallenge['color'].withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _todayChallenge['color'],
                      _todayChallenge['color'].withOpacity(0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _todayChallenge['icon'],
                  color: AppColors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Today's Challenge",
                      style: GoogleFonts.inter(
                        color: AppColors.lightText,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      _todayChallenge['title'],
                      style: GoogleFonts.outfit(
                        color: AppColors.darkText,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              if (_isCompleted)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: AppColors.success.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    FeatherIcons.check,
                    color: AppColors.success,
                    size: 20,
                  ),
                ).animate().scale(duration: 300.ms, curve: Curves.elasticOut),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _todayChallenge['description'],
            style: GoogleFonts.inter(
              color: AppColors.lightText,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _toggleComplete,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isCompleted
                    ? AppColors.success
                    : _todayChallenge['color'],
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isCompleted
                        ? FeatherIcons.checkCircle
                        : FeatherIcons.circle,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _isCompleted ? 'Completed!' : 'Mark as Complete',
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
