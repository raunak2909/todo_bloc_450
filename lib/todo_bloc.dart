import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_bloc_450/db_helper.dart';
import 'package:todo_bloc_450/todo_event.dart';
import 'package:todo_bloc_450/todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  DBHelper dbHelper;

  TodoBloc({required this.dbHelper}) : super(TodoInitialState()) {
    on<AddTodoEvent>((event, emit) async {
      emit(TodoLoadingState());

      bool check = await dbHelper.addTodo(
        title: event.title,
        desc: event.desc,
        priority: event.priority,
      );

      if(check){
        List<Map<String, dynamic>> mTodo = await dbHelper.fetchAllTodo();
        emit(TodoLoadedState(mData: mTodo));
      } else {
        emit(TodoErrorState(errorMsg: "Something went wrong"));
      }

    });

    on<FetchInitialTodoEvent>((event, emit) async{
      emit(TodoLoadingState());
      List<Map<String, dynamic>> mTodo = await dbHelper.fetchAllTodo();
      emit(TodoLoadedState(mData: mTodo));
    });

    on<CheckTodoEvent>((event, emit) async{
      emit(TodoLoadingState());

      bool check = await dbHelper.checkTodo(id: event.id, isCompleted: event.isCompleted);

      if(check){
        List<Map<String, dynamic>> mTodo = await dbHelper.fetchAllTodo();
        emit(TodoLoadedState(mData: mTodo));
      } else {
        emit(TodoErrorState(errorMsg: "Something went wrong"));
      }
    });
  }
}
