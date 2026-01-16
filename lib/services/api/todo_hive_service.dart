import 'package:hive/hive.dart';
import '../../models/todo_model.dart';

class TodoHiveService {
  static const String boxName = 'todos';

  Future<Box<TodoModel>> _openBox() async {
    return Hive.openBox<TodoModel>(boxName);
  }

  Future<void> saveTodos(List<TodoModel> todos) async {
    final box = await _openBox();
    await box.clear();
    for (var todo in todos) {
      await box.put(todo.id, todo);
    }
  }

  Future<List<TodoModel>> getTodos() async {
    final box = await _openBox();
    return box.values.toList();
  }
}
