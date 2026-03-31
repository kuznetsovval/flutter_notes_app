import 'package:flutter/material.dart';
import 'pages/notes_home.dart';
import 'pages/notes_editor.dart';
import 'pages/notes_info.dart';
import 'pages/notes_search.dart';
import 'pages/notes_settings.dart';
import 'pages/notes_trash.dart';
import 'pages/notes_loading.dart';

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
      initialRoute: '/',
      routes: {
        '/': (context) => const LoadingScreen(),
        '/home': (context) => const NotesListScreen(),
        '/editor': (context) => const NoteDetailScreen(),
        '/settings/info': (context) => const InfoScreen(),
        '/search': (context) => const SearchScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/trash': (context) => const TrashScreen(),
      },
    );
  }
}