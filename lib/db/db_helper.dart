import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static const String DB_NAME = 'expense_tracker.db';
  static const String TABLE_NAME = 'expenses';
  static const int DB_VERSION = 1;

  static const String COLUMN_DESCRIPTION = 'description';
  static const String COLUMN_CATEGORY = 'category';
  static const String COLUMN_AMOUNT = 'amount';
  static const String COLUMN_DATE = 'date';


  // Singleton pattern
  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, DB_NAME);

    return await openDatabase(
      path,
      version: DB_VERSION,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $TABLE_NAME (
            $COLUMN_DESCRIPTION TEXT,
            $COLUMN_CATEGORY TEXT,
            $COLUMN_AMOUNT REAL,
            $COLUMN_DATE TEXT,
            $COLUMN_CATEGORY TEXT
          )
        ''');
      },
    );
  }

  // Insert expense
  static Future<int> insertExpense(Map<String, dynamic> expense) async {
    final db = await database;
    return await db.insert(TABLE_NAME, expense,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // Get all expenses
  static Future<List<Map<String, dynamic>>> getExpenses() async {
    final db = await database;
    return await db.query(TABLE_NAME, orderBy: '$COLUMN_DATE DESC');
  }

  // Update expense
  static Future<int> updateExpense(Map<String, dynamic> expense) async {
    final db = await database;
    return await db.update(
      TABLE_NAME,
      where: '$COLUMN_DESCRIPTION = ?',
      whereArgs: [description],
    );
  }

  // Close DB
  static Future closeDB() async {
    final db = await database;
    db.close();
  }
}
