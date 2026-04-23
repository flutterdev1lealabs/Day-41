class Task {
  final int id;
  final String title;
  final bool completed;

  // Constructor to create a Task object
  Task({required this.id, required this.title, required this.completed});

  // A factory constructor to convert JSON (Map) into a Task object
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      completed: json['completed'],
    );
  }
}