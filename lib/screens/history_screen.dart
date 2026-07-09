import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/fitness_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity History'),
      ),
      body: Consumer<FitnessProvider>(
        builder: (context, provider, child) {
          final activities = provider.activities;
          if (activities.isEmpty) {
            return const Center(child: Text('No activities logged yet.'));
          }
          return ListView.builder(
            itemCount: activities.length,
            itemBuilder: (context, index) {
              final activity = activities[index];
              return Dismissible(
                key: ValueKey(activity.id),
                background: Container(
                  color: Theme.of(context).colorScheme.error,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 4,
                  ),
                  child: const Icon(Icons.delete, color: Colors.white, size: 40),
                ),
                direction: DismissDirection.endToStart,
                onDismissed: (direction) {
                  provider.deleteActivity(activity.id!);
                },
                child: Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 4,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: FittedBox(
                          child: Text('${activity.calories}\nkcal', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: Theme.of(context).colorScheme.onPrimaryContainer),),
                        ),
                      ),
                    ),
                    title: Text(activity.name),
                    subtitle: Text(
                      DateFormat.yMMMd().format(activity.date),
                    ),
                    trailing: Text('${activity.duration} min'),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
