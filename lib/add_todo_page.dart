import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_bloc_450/todo_bloc.dart';
import 'package:todo_bloc_450/todo_event.dart';

class AddTodoPage extends StatelessWidget {
  const AddTodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Todo'),
      ),
      body: Center(
        child: IconButton(onPressed: (){
          context.read<TodoBloc>().add(AddTodoEvent(title: 'title', desc: 'desc', priority: 1));
        }, icon: Icon(Icons.add)),
      ),
    );
  }
}
