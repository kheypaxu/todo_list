import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/todo_service.dart';
import '../widgets/todo_item.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ToDoService _todoService = ToDoService();
  final TextEditingController _textController = TextEditingController();
  
  @override
  void dispose() {
    _todoService.dispose();
    _textController.dispose();
    super.dispose();
  }
  
  void _addToDoItem() {
    if (_textController.text.isNotEmpty) {
      _todoService.addToDo(_textController.text);
      _textController.clear();
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('To-Do List'),
      ),
      body: StreamBuilder<List<ToDo>>(
        stream: _todoService.todosStream,
        initialData: [],
        builder: (context, snapshot) {
          final todos = snapshot.data!;
          
          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              return ToDoItem(
                todo: todos[index],
                onDelete: () => _todoService.deleteToDo(todos[index].id),
                onToggle: () => _todoService.toggleToDoStatus(todos[index].id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _displayAddToDoDialog(context),
        tooltip: 'Add To-Do',
        child: Icon(Icons.add),
      ),
    );
  }
  
  Future<void> _displayAddToDoDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Add a new to-do item'),
          content: TextField(
            controller: _textController,
            decoration: InputDecoration(hintText: 'Enter to-do item'),
            autofocus: true,
            onSubmitted: (_) => _addToDoItem(),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
                _textController.clear();
              },
            ),
            TextButton(
              child: Text('Add'),
              onPressed: () {
                _addToDoItem();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}