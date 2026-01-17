abstract class TodoEvent{}

class AddTodoEvent extends TodoEvent{
  String title, desc;
  int priority;
  AddTodoEvent({required this.title, required this.desc, required this.priority});
}
class FetchInitialTodoEvent extends TodoEvent{}
class CheckTodoEvent extends TodoEvent{
  int id;
  bool isCompleted;
  CheckTodoEvent({required this.id, required this.isCompleted});
}