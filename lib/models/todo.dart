class ToDo {
  final String id;
  final String title;
  final String description;
  final bool isDone;
  final DateTime createdAt;

  ToDo({
    required this.id,
    required this.title,
    this.description = '',
    this.isDone = false,
    required this.createdAt,
  });

  // Toggle completion status
  ToDo toggleDone() {
    return ToDo(
      id: id,
      title: title,
      description: description,
      isDone: !isDone,
      createdAt: createdAt,
    );
  }
}