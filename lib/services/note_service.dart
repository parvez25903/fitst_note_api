import 'package:mongo_dart/mongo_dart.dart';

class MongoService {
  static Db? _db;
  static DbCollection? noteCollection;

  /// Connect to MongoDB
  static Future<void> connect() async {
    if (_db != null && _db!.isConnected) return;

    // 👉 Local MongoDB connection (if running locally)
    // For MongoDB Atlas, replace this URI:
    // "mongodb+srv://<user>:<password>@cluster.mongodb.net/notes_app"
    _db = await Db.create("mongodb://127.0.0.1:27017/notes_app");
    await _db!.open();

    noteCollection = _db!.collection("notes");
    print("✅ MongoDB Connected");
  }

  /// Get all notes
  static Future<List<Map<String, dynamic>>> getNotes() async {
    await connect();
    return await noteCollection!.find().toList();
  }

  /// Get single note by ID
  static Future<Map<String, dynamic>?> getNoteId(String id) async {
    await connect();
    final objectId = ObjectId.parse(id);
    return await noteCollection!.findOne(where.id(objectId));
  }

  /// Create new note
  static Future<void> createNote(Map<String, dynamic> note) async {
    await connect();
    await noteCollection!.insertOne(note);
  }

  /// Update note by ID
  static Future<void> updateNote(String id, Map<String, dynamic> data) async {
    await connect();
    final objectId = ObjectId.parse(id);
    await noteCollection!.updateOne(
      where.id(objectId),
      modify
          .set('title', data['title'])
          .set('content', data['content'])
          .set('updatedAt', DateTime.now().toIso8601String()),
    );
  }

  /// Delete note by ID
  static Future<void> deleteNote(String id) async {
    await connect();
    final objectId = ObjectId.parse(id);
    await noteCollection!.deleteOne(where.id(objectId));
  }
}
