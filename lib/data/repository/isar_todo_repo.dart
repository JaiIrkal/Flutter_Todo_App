import 'package:isar/isar.dart';
import 'package:todo_app_new/data/models/isar_todo.dart';
import 'package:todo_app_new/domain/models/todo.dart';
import 'package:todo_app_new/domain/repository/todo_repo.dart';

/**
 * 
 * Database Repo
 * 
 * This implements todo repo
 */
class IsarTodoRepo implements TodoRepo{
  // database
  final Isar db;

  IsarTodoRepo(this.db);

  // get Todos
  @override
  Future<List<Todo>> getTodos() async {
    
    // Fetch from db
    final todos = await db.isarTodos.where().findAll();

    // return todos
    return todos.map((isarTodo) => isarTodo.toDomain()).toList();
  }

  // Add todo
  @override
  Future<void> addTodo(Todo newtodo) async {
    // Convert todo to isarTodo
    final todoIsar = IsarTodo.fromDomain(newtodo);

    // Store in db
    return db.writeTxn(() => db.isarTodos.put(todoIsar));
  }

  // Update todo
  @override
  Future<void> updateTodo(Todo todo) {

    // Convert todo to isarTodo
    final todoIsar = IsarTodo.fromDomain(todo);

    // Store in db
    return db.writeTxn(() => db.isarTodos.put(todoIsar));
  }

  // delete todo
  @override
  Future<void> deleteTodo(Todo todo) async {
    await db.writeTxn(() => db.isarTodos.delete(todo.id));
  }
}