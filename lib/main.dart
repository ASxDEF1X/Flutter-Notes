import 'package:flutter/material.dart';
import 'database/app_database.dart';
import 'database/app_repository.dart';
import 'home/home_page.dart';

void main() {
  final db = AppDatabase();
  final repository = AppRepositoryImpl(db: db);
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final AppRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Заметки',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(repository: repository),
    );
  }
}