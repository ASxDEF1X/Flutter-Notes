import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../add/add_page.dart';
import '../detail/detail_page.dart';
import '../database/app_repository.dart';
import 'home_state.dart';
import 'home_view_model.dart';

class HomePage extends StatelessWidget {
  final AppRepository repository;

  const HomePage({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeViewModel(repository: repository),
      child: _HomeContent(repository: repository),
    );
  }
}

class _HomeContent extends StatelessWidget {
  final AppRepository repository;

  const _HomeContent({required this.repository});

  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return '$d.$m.${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Заметки'),
      ),
      body: BlocBuilder<HomeViewModel, HomeState>(
        builder: (context, state) {
          if (state.isEmpty) {
            return const Center(
              child: Text(
                'У вас ещё нет заметок.\nНажмите + чтобы добавить',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.notes.length,
            itemBuilder: (context, index) {
              final note = state.notes[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 2,
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: Text(
                    note.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        note.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(note.createdAt),
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  isThreeLine: true,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            DetailPage(note: note, repository: repository),
                      ),
                    );
                    context.read<HomeViewModel>().loadNotes();
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                    onPressed: () =>
                        context.read<HomeViewModel>().deleteNote(note.id),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: Builder(
        builder: (ctx) => FloatingActionButton(
          onPressed: () async {
            await Navigator.push(
              ctx,
              MaterialPageRoute(
                builder: (_) => AddPage(repository: repository),
              ),
            );
            ctx.read<HomeViewModel>().loadNotes();
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}