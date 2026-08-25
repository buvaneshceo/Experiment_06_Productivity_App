import '../models/app_models.dart';

final List<Task> tasks = [
  Task(
    'Finish UI mockups',
    done: true,
  ),
  Task(
    'Review pull request',
  ),
  Task(
    'Prepare demo',
  ),
];

final List<Note> notes = [
  Note(
    'Sprint retro ideas',
    'Discuss velocity and blockers.',
  ),
  Note(
    'Grocery list',
    'Milk, eggs, bread.',
  ),
];

int secondsTrackedToday = 0;