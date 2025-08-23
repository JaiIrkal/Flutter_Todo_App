// ignore: dangling_library_doc_comments, slash_for_doc_comments
/**
 * TODO Model
 * - id
 * - text
 * - isCompleted
 */

// Methods - Toggling on and off
class Todo {
  final int id;
  final String text;
  final bool isCompleted;

  Todo({
    required this.id,
    required this.text,
    this.isCompleted = false,
  });

  Todo toggle() {
    return Todo(id: id, text: text, isCompleted: !isCompleted);
  }
}
