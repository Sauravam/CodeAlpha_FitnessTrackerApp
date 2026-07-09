class Activity {
  final int? id;
  final String name;
  final int duration; // in minutes
  final int calories;
  final DateTime date;

  Activity({
    this.id,
    required this.name,
    required this.duration,
    required this.calories,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'duration': duration,
      'calories': calories,
      'date': date.toIso8601String(),
    };
  }

  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      id: map['id'],
      name: map['name'],
      duration: map['duration'],
      calories: map['calories'],
      date: DateTime.parse(map['date']),
    );
  }
}
