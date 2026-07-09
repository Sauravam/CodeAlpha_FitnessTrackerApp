import 'package:flutter/foundation.dart';
import '../models/activity.dart';
import '../database/database_helper.dart';

class FitnessProvider with ChangeNotifier {
  List<Activity> _activities = [];
  List<Activity> get activities => _activities;

  final int _dailyGoalSteps = 10000;
  final int _dailyGoalCalories = 500;
  
  int get dailyGoalSteps => _dailyGoalSteps;
  int get dailyGoalCalories => _dailyGoalCalories;

  FitnessProvider() {
    loadActivities();
  }

  Future<void> loadActivities() async {
    _activities = await DatabaseHelper().getActivities();
    notifyListeners();
  }

  Future<void> addActivity(Activity activity) async {
    await DatabaseHelper().insertActivity(activity);
    await loadActivities();
  }

  Future<void> deleteActivity(int id) async {
    await DatabaseHelper().deleteActivity(id);
    await loadActivities();
  }

  List<Activity> getActivitiesForDate(DateTime date) {
    return _activities.where((a) {
      return a.date.year == date.year &&
             a.date.month == date.month &&
             a.date.day == date.day;
    }).toList();
  }

  int getTotalCaloriesForDate(DateTime date) {
    final dailyActivities = getActivitiesForDate(date);
    return dailyActivities.fold(0, (sum, item) => sum + item.calories);
  }

  int getTotalDurationForDate(DateTime date) {
    final dailyActivities = getActivitiesForDate(date);
    return dailyActivities.fold(0, (sum, item) => sum + item.duration);
  }
}
