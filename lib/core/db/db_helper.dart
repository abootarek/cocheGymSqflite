import 'package:fitness_time/featuers/home/data/model/home_screen.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DataBaseHelper {
  static final DataBaseHelper dataBaseHelper = DataBaseHelper();
  Database? _database;

  // Getter للـ Database
  Future<Database?> get database async {
    if (_database != null) return _database;
    _database = await initDatabase();
    return _database;
  }

  // تهيئة قاعدة البيانات
  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'subscriptions.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: createDataBase,
    );
  }

  // إنشاء الجدول
  Future<void> createDataBase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Subscriptions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        startDate TEXT,
        endDate TEXT,
        price REAL
      )
    ''');
  }

  // إدخال اشتراك
  Future<int> insertSubscription(SubscriptionModel subscription) async {
    final db = await database;
    return await db!.insert('Subscriptions', subscription.toMap());
  }

  // جلب كل الاشتراكات
  Future<List<SubscriptionModel>> getAllSubscriptions() async {
    final db = await database;
    List<Map<String, dynamic>> subsJson = await db!.query('Subscriptions');
    List<SubscriptionModel> subs =
        subsJson.map((subJson) => SubscriptionModel.fromMap(subJson)).toList();
    print("📌 Subscriptions fetched: $subsJson");
    return subs;
  }

  // حذف كل الاشتراكات
  Future<void> deleteAllSubscriptions() async {
    final db = await database;
    await db!.delete('Subscriptions');
    print("✅ تم حذف كل الاشتراكات");
  }

  // حذف اشتراك واحد
  Future<void> deleteOneSubscription(int id) async {
    final db = await database;
    await db!.delete('Subscriptions', where: 'id = ?', whereArgs: [id]);
    print("✅ تم حذف الاشتراك");
  }

  // تعديل اشتراك
  Future<void> updateSubscription(SubscriptionModel subscription) async {
    final db = await database;
    await db!.update(
      'Subscriptions',
      subscription.toMap(),
      where: 'id = ?',
      whereArgs: [subscription.id],
    );
    print("✅ تم تعديل الاشتراك");
  }
}
