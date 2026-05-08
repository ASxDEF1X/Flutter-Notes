import 'note.dart';

class AppDatabase {
  final List<Note> _noteList = [
    Note(
      id: 1,
      title: 'Купить продукты',
      description: 'Молоко, хлеб, яйца, масло',
      createdAt: DateTime(2025, 1, 5),
    ),
    Note(
      id: 2,
      title: 'Изучить Flutter',
      description: 'Пройти курс по Flutter и Dart, сделать проект',
      createdAt: DateTime(2025, 2, 10),
    ),
    Note(
      id: 3,
      title: 'Позвонить маме',
      description: 'Не забыть позвонить вечером после работы',
      createdAt: DateTime(2025, 3, 15),
    ),
  ];

  // READ
  List<Note> getList() => List.from(_noteList);

  // CREATE
  void addNote(Note note) => _noteList.add(note);

  // UPDATE
  void updateNote(Note note) {
    final index = _noteList.indexWhere((n) => n.id == note.id);
    if (index != -1) _noteList[index] = note;
  }

  // DELETE
  void deleteNote(int id) => _noteList.removeWhere((n) => n.id == id);
}