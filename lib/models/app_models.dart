class Task {
  String title;
  bool done;

  Task(
    this.title, {
    this.done = false,
  });
}

class Note {
  String title;
  String body;

  Note(
    this.title,
    this.body,
  );
}