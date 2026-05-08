import 'package:flutter_bloc/flutter_bloc.dart';
import '../database/app_repository.dart';
import 'home_state.dart';

class HomeViewModel extends Cubit<HomeState> {
  final AppRepository repository;

  HomeViewModel({required this.repository})
      : super(const HomeState(notes: [])) {
    loadNotes();
  }

  void loadNotes() {
    emit(HomeState(notes: repository.getList()));
  }

  void deleteNote(int id) {
    repository.deleteNote(id);
    loadNotes();
  }
}