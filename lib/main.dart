import 'package:flutter/material.dart';
import 'pages/notes_home.dart';
import 'pages/notes_editor.dart';
import 'pages/notes_info.dart';
import 'pages/notes_search.dart';
import 'pages/notes_settings.dart';
import 'pages/notes_trash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
      ),
      home: const NotesListScreen(),
      // home: const NoteDetailScreen(),
      // home: const InfoScreen(),
      // home: const SearchScreen(),
      // home: const SettingsScreen(),
      // home: const TrashScreen(),
    );
  }
}