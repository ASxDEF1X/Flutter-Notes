import '../database/note.dart';

class DetailState {
  final Note note;
  final bool isEditing;
  final bool isSaved;

  const DetailState({
    required this.note,
    this.isEditing = false,
    this.isSaved = false,
  });

  DetailState copyWith({Note? note, bool? isEditing, bool? isSaved}) {
    return DetailState(
      note: note ?? this.note,
      isEditing: isEditing ?? this.isEditing,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}