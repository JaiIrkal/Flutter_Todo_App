import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:todo_app_new/data/models/isar_todo.dart';
import 'package:todo_app_new/data/repository/isar_todo_repo.dart';
import 'package:todo_app_new/domain/repository/todo_repo.dart';
import 'package:todo_app_new/presentation/todo_page.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  // Get Directory
  final dir = await getApplicationDocumentsDirectory();

  // open ISAR Db
  final isar = await Isar.open([IsarTodoSchema], directory: dir.path);

  // Initialize repo with ISAR Db
  final isarTodoRepo = IsarTodoRepo(isar);

  runApp(MyApp(todoRepo: isarTodoRepo,));
}

class MyApp extends StatelessWidget {

  final TodoRepo todoRepo;
  const MyApp({super.key, required this.todoRepo});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TodoPage(todoRepo: todoRepo),
    );
  }
}
