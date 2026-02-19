import 'dart:async';
import 'package:uuid/uuid.dart';
import '../models/todo.dart';

class ToDoService {
  // In a real app, this would connect to a database or API
  // For simplicity, we'll use an in-memory list
  final List<ToDo> _todos = [];
  
  // Stream to notify listeners of changes
  final StreamController<List<ToDo>> _todoController = StreamController<List<ToDo>>.broadcast();
  
  Stream<List<ToDo>> get todosStream => _todoController.stream;
  
  List<ToDo> get todos => List.unmodifiable(_todos);
  
  void addToDo(String title, {String description = ''}) {
    final newTodo = ToDo(
      id: Uuid().v4(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );
    
    _todos.add(newTodo);
    _todoController.add(_todos);
  }
  
  void toggleToDoStatus(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos[index] = _todos[index].toggleDone();
      _todoController.add(_todos);
    }
  }
  
  void deleteToDo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    _todoController.add(_todos);
  }
  
  void dispose() {
    _todoController.close();
  }
}