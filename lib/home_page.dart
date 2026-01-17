import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_bloc_450/add_todo_page.dart';
import 'package:todo_bloc_450/db_helper.dart';
import 'package:todo_bloc_450/todo_bloc.dart';
import 'package:todo_bloc_450/todo_event.dart';
import 'package:todo_bloc_450/todo_state.dart';

class HomePage extends StatefulWidget {


  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();
    context.read<TodoBloc>().add(FetchInitialTodoEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: BlocBuilder<TodoBloc, TodoState>(builder: (_, state) {
        if (state is TodoLoadingState) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is TodoErrorState) {
          return Center(
            child: Text(state.errorMsg),
          );
        }

        if (state is TodoLoadedState) {
          return state.mData.isNotEmpty ? ListView.builder(
              itemCount: state.mData.length,
              itemBuilder: (_, index) {
                return CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(state.mData[index][DBHelper.columnTodoTitle]),
                  subtitle: Text(state.mData[index][DBHelper.columnTodoDesc]),
                    value: state.mData[index][DBHelper.columnTodoIsCompleted] ==
                        1,
                    onChanged: (value) {
                      context.read<TodoBloc>().add(CheckTodoEvent(id: state
                          .mData[index][DBHelper.columnTodoId],
                          isCompleted: value ?? false));
                    });
              }) : Center(
            child: Text('No Todos yet!!'),
          );
        }

        return Container();
      }),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => AddTodoPage(),));
      }, child: Icon(Icons.add),),
    );
  }
}
