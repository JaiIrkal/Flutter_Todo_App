// ignore: dangling_library_doc_comments
// ignore_for_file: slash_for_doc_comments

import 'package:isar/isar.dart';
import 'package:todo_app_new/domain/models/todo.dart';

/**
 * Converts todo model into isar todo model that can be stored in isar database
 */
// Generate isar todo object run : flutter pub run build_runner build
part 'isar_todo.g.dart';

@collection
class IsarTodo {
  Id id = Isar.autoIncrement;
  late String text;
  late bool isCompleted;

  // Convert isar object to todo object in the app
  Todo toDomain(){
    return Todo(id: id, text: text, isCompleted: isCompleted);
  }

  // Convert pure todo object to isar object to store in isar db
  static IsarTodo fromDomain(Todo todo){
    return IsarTodo()
    ..id = todo.id
    ..text = todo.text
    ..isCompleted = todo.isCompleted;
  }
}