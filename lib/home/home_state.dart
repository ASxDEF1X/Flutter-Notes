import '../database/note.dart';

class HomeState {
  final List<Note> notes;

  const HomeState({required this.notes});

  bool get isEmpty => notes.isEmpty;
}