import 'app_database.dart';
import 'note.dart';

abstract class AppRepository {
  List<Note> getList();
  void addNote(Note note);
  void updateNote(Note note);
  void deleteNote(int id);
}

class AppRepositoryImpl extends AppRepository {
  final AppDatabase db;

  AppRepositoryImpl({required this.db});

  @override
  List<Note> getList() => db.getList();

  @override
  void addNote(Note note) => db.addNote(note);

  @override
  void updateNote(Note note) => db.updateNote(note);

  @override
  void deleteNote(int id) => db.deleteNote(id);
}