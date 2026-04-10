import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

enum TimeRange { week, month }

class AnalyticsService {
  // Mock data for Mood Trends
  List<FlSpot> getMoodData(TimeRange range) {
    if (range == TimeRange.week) {
      return const [
        FlSpot(0, 3),
        FlSpot(1, 4),
        FlSpot(2, 3.5),
        FlSpot(3, 5),
        FlSpot(4, 4),
        FlSpot(5, 6),
        FlSpot(6, 5.5),
      ];
    } else {
      // Month data (simulated with fewer points for smoothness)
      return const [
        FlSpot(0, 3),
        FlSpot(5, 4),
        FlSpot(10, 3.5),
        FlSpot(15, 5),
        FlSpot(20, 4.5),
        FlSpot(25, 6),
        FlSpot(30, 5),
      ];
    }
  }

  // Mock data for Activity/Habits (Bar Chart)
  List<BarChartGroupData> getActivityData(TimeRange range) {
    if (range == TimeRange.week) {
      return [
        _makeBarData(0, 5, 10),
        _makeBarData(1, 6, 10),
        _makeBarData(2, 4, 10),
        _makeBarData(3, 8, 10),
        _makeBarData(4, 7, 10),
        _makeBarData(5, 5, 10),
        _makeBarData(6, 9, 10),
      ];
    } else {
      // Monthly summary (4 weeks)
      return [
        _makeBarData(0, 25, 50),
        _makeBarData(1, 30, 50),
        _makeBarData(2, 20, 50),
        _makeBarData(3, 40, 50),
      ];
    }
  }

  BarChartGroupData _makeBarData(int x, double y, double maxY) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: const Color(0xFF98FB98), // AppColors.mintGreen
          width: 16,
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: maxY,
            color: const Color(0xFFF5F5F5), // AppColors.softWhite
          ),
          borderRadius: BorderRadius.circular(8),
        ),
      ],
    );
  }
}
