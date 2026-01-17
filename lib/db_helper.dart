import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  DBHelper._();

  static DBHelper getInstance() => DBHelper._();

  Database? mDB;

  static const String dbName = 'todos.db';
  static const String tableName = 'todos';
  static const String columnTodoId = 't_id';
  static const String columnTodoTitle = 't_title';
  static const String columnTodoDesc = 't_desc';
  static const String columnTodoIsCompleted = 't_iis_completed';
  static const String columnTodoPriority = 't_priority';
  static const String columnTodoCreatedAt = 't_created_at';

  Future<Database> initDB() async {
    mDB ??= await openDB();
    return mDB!;
  }

  openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, dbName);

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        db.execute(
          " create table $tableName ( $columnTodoId integer primary key autoincrement, $columnTodoTitle text, $columnTodoDesc text, $columnTodoIsCompleted integer, $columnTodoPriority integer, $columnTodoCreatedAt text )",
        );
      },
    );
  }

  Future<bool> addTodo({
    required String title,
    required String desc,
    required int priority,
  }) async {
    var db = await initDB();
    int rowsEffected = await db.insert(tableName, {
      columnTodoTitle: title,
      columnTodoDesc: desc,
      columnTodoIsCompleted: 0, //false
      columnTodoPriority: priority,
      columnTodoCreatedAt: DateTime.now().millisecondsSinceEpoch.toString(),
    });
    return rowsEffected > 0;
  }

  Future<List<Map<String, dynamic>>> fetchAllTodo() async {
    var db = await initDB();
    return await db.query(tableName);
  }

  Future<bool> checkTodo({required int id, required bool isCompleted}) async {
    var db = await initDB();

    int rowsEffected = await db.update(
      tableName,
      {columnTodoIsCompleted: isCompleted ? 1 : 0},
      where: "$columnTodoId = ?",
      whereArgs: ["$id"],
    );

    return rowsEffected > 0;
  }
}
