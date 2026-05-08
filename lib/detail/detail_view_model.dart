import 'package:flutter_bloc/flutter_bloc.dart';
import '../database/app_repository.dart';
import '../database/note.dart';
import 'detail_state.dart';

class DetailViewModel extends Cubit<DetailState> {
  final AppRepository repository;

  DetailViewModel({required this.repository, required Note note})
      : super(DetailState(note: note));

  void toggleEdit() {
    emit(state.copyWith(isEditing: !state.isEditing, isSaved: false));
  }

  void saveNote(String title, String description) {
    if (title.trim().isEmpty) return;

    final updated = state.note.copyWith(
      title: title.trim(),
      description: description.trim(),
    );
    repository.updateNote(updated);
    emit(state.copyWith(note: updated, isEditing: false, isSaved: true));
  }
}