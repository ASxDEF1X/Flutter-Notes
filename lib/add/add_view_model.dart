import 'package:flutter_bloc/flutter_bloc.dart';
import '../database/app_repository.dart';
import '../database/note.dart';
import 'add_state.dart';

class AddViewModel extends Cubit<AddState> {
  final AppRepository repository;

  AddViewModel({required this.repository}) : super(const AddState());

  void addNote(String title, String description) {
    if (title.trim().isEmpty) return;

    final note = Note(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title.trim(),
      description: description.trim(),
      createdAt: DateTime.now(),
    );
    repository.addNote(note);
    emit(const AddState(isSaved: true));
  }
}