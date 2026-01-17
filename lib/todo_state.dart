abstract class TodoState{}

class TodoInitialState extends TodoState{}

class TodoLoadingState extends TodoState{}

class TodoErrorState extends TodoState{
  String errorMsg;
  TodoErrorState({required this.errorMsg});
}

class TodoLoadedState extends TodoState{
  List<Map<String, dynamic>> mData;
  TodoLoadedState({required this.mData});
}