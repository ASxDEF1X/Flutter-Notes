import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../database/app_repository.dart';
import '../database/note.dart';
import 'detail_state.dart';
import 'detail_view_model.dart';

class DetailPage extends StatelessWidget {
  final Note note;
  final AppRepository repository;

  const DetailPage({super.key, required this.note, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DetailViewModel(repository: repository, note: note),
      child: const _DetailContent(),
    );
  }
}

class _DetailContent extends StatefulWidget {
  const _DetailContent();

  @override
  State<_DetailContent> createState() => _DetailContentState();
}

class _DetailContentState extends State<_DetailContent> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    final note = context.read<DetailViewModel>().state.note;
    _titleController = TextEditingController(text: note.title);
    _descriptionController = TextEditingController(text: note.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return '$d.$m.${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DetailViewModel, DetailState>(
      listener: (context, state) {
        if (!state.isEditing) {
          _titleController.text = state.note.title;
          _descriptionController.text = state.note.description;
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: const Text('Заметка'),
            actions: [
              if (state.isEditing)
                IconButton(
                  icon: const Icon(Icons.save),
                  onPressed: () => context.read<DetailViewModel>().saveNote(
                        _titleController.text,
                        _descriptionController.text,
                      ),
                )
              else
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () =>
                      context.read<DetailViewModel>().toggleEdit(),
                ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _titleController,
                  enabled: state.isEditing,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    border: state.isEditing
                        ? const OutlineInputBorder()
                        : InputBorder.none,
                    labelText: state.isEditing ? 'Заголовок' : null,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatDate(state.note.createdAt),
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: TextField(
                    controller: _descriptionController,
                    enabled: state.isEditing,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      border: state.isEditing
                          ? const OutlineInputBorder()
                          : InputBorder.none,
                      labelText: state.isEditing ? 'Описание' : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}