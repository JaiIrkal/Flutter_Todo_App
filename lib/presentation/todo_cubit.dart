import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_new/domain/models/todo.dart';
import 'package:todo_app_new/domain/repository/todo_repo.dart';

/**
 * This is for simple state management
 * Each cubit is list of todos
 */
class TodoCubit extends Cubit<List<Todo>>{

  final TodoRepo todoRepo;

  TodoCubit(this.todoRepo) : super([]) {
    loadTodos();
  }

  // Load
  Future<void> loadTodos() async {

    // Fetch list of todos
    final todoList = await todoRepo.getTodos();

    // Emit fetched list as the new state
    emit(todoList);
  }

  // Add 
  Future<void> addTodo(String text) async {

    // create new todo
    final newTodo = Todo(
      id: DateTime.now().millisecondsSinceEpoch,
      text: text,
    );

    // save new todo to repo
    await todoRepo.addTodo(newTodo);
    emit([...state, newTodo]);
    // re-load
    await loadTodos();
  }

  // Delete 
  Future<void> deleteTodo(Todo todo) async {

    // delete the mentioned todo
    await todoRepo.deleteTodo(todo);

    // reload todos
    await loadTodos();
  }

  // Toggle
  Future<void> toggleCompletion(Todo todo) async {
    
    // toggle completion status of the todo task
    final updatedTodo = todo.toggle();

    // update the todo in repository
    await todoRepo.updateTodo(updatedTodo);

    // reload todos
    await loadTodos();
  }
}