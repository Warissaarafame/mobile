import 'package:path/path.dart';
import 'user.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._instance();
  static Database? _database

  DatabaseHelper._instance();

  Future<Database> get db async{
    _database ??= await initDb();
    return _database!;
  }

  Future<Database> initDb() async{
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath,'appDB.db');
    return await openDatabase(path,version: 1, onCreate: _onCreate);
  }
  Future _onCreate(Database db, int version) async{
    await db.execute('''CREATE TABLE tbUsers (id INTEGER PRIMARY KEY,username TEXT email TEXT)
    ''');
  }
  Future<int> insertUser(User user) async {
    Database db = await instance.db;
    return await db.insert('tbUser', uesr.toMap());
  }
  Future<List<Map<String,dynamic>>> queryAllUser() async{
    Database db = await instance.db;
    return await db.query('tbUsers');
  }
  Future<int> updateUser(User user) async{
    Database db = await instance.db;
    return await db.update('tbUsers',user.toMap(),where:'id = ?',whereArgs:[user.id]);
  }
  Future<int> deleteUser(int id) async{
    Database db = await instance.db;
    return await db.delete('tbUsers',where:'id = ?',whereArgs:[user.id]);
  }
  Future<int> deleteUser() async{
    Database db = await instance.db;
    await db.query('tbUsers');
  }
  Future<void> initializeUsers() async{
    List<User> usersToAdd = [
      User(username: 'john', email: 'john@email.com'),
      User(username: 'jane', email: 'jane@email.com'),
      User(username: 'Aline', email: 'john@email.com'),
      User(username: 'john', email: 'john@email.com'),
    ];
  }
}