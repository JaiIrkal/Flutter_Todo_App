import 'package:todo_app_new/domain/models/todo.dart';

abstract class TodoRepo {

  // Get list of todos
  Future<List<Todo>> getTodos();

  // add a new todo
  Future<void>addTodo(Todo newtodo);

  // update an existing todo
  Future<void>updateTodo(Todo todo);

  // delete a todo
  Future<void>deleteTodo(Todo todo);

}

