
class GoalModel {
  final String id;
  final String userId;
  final String title;
  final String category;
  final double current;
  final double target;
  final String unit;
  final int colorValue; 
  final String iconKey; 

  GoalModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.category,
    required this.current,
    required this.target,
    required this.unit,
    required this.colorValue,
    required this.iconKey,
  });

  double get progress => (current / target).clamp(0.0, 1.0);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'category': category,
      'current': current,
      'target': target,
      'unit': unit,
      'colorValue': colorValue,
      'iconKey': iconKey,
    };
  }

  factory GoalModel.fromMap(Map<String, dynamic> map, String docId) {
    return GoalModel(
      id: docId,
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      category: map['category'] ?? 'General',
      current: (map['current'] ?? 0).toDouble(),
      target: (map['target'] ?? 1).toDouble(),
      unit: map['unit'] ?? '',
      colorValue: map['colorValue'] ?? 0xFFFFFFFF,
      iconKey: map['iconKey'] ?? 'circle',
    );
  }
}
