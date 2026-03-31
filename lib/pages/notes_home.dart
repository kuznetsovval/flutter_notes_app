import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

class NoteItem {
  final String title;
  final Color backgroundColor;

  NoteItem({required this.title, required this.backgroundColor});
}

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  _NotesListScreenState createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  final List<NoteItem> notes = [
    NoteItem(title: 'UI concepts worth\nexisting', backgroundColor: const Color(0xFFFD99FF)),
    NoteItem(title: 'Book Review: The\nDesign of Everyday\nThings by Don Norman', backgroundColor: const Color(0xFFFF9E9E)),
    NoteItem(title: 'Animes produced by\nUfotable', backgroundColor: const Color(0xFF91F48F)),
    NoteItem(title: 'Mangas planned to\nread', backgroundColor: const Color(0xFFFFF599)),
    NoteItem(title: 'Awesome tweets\ncollection', backgroundColor: const Color(0xFF9EFFFF)),
    NoteItem(title: 'List of free & open source\napps', backgroundColor: const Color(0xFFB69CFF)),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);

    Widget content = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22.0, 51.0, 22.0, 41.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Notes',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Nunito',
                  fontSize: 43,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: [
                  _buildTopButton(Icons.search, () {
                    Navigator.pushNamed(context, '/search');
                  }),
                  const SizedBox(width: 12),
                  _buildTopButton(Icons.delete_sweep, () {
                    Navigator.pushNamed(context, '/trash');
                  }),
                  const SizedBox(width: 12),
                  _buildTopButton(Icons.settings_outlined, () {
                    Navigator.pushNamed(context, '/settings');
                  }),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(24.0, 0, 25.0, 120.0),
            itemCount: notes.length,
            separatorBuilder: (context, index) => const SizedBox(height: 25),
            itemBuilder: (context, index) {
              final note = notes[index];
              return InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () {
                  Navigator.pushNamed(context, '/editor');
                },
                child: Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: note.backgroundColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    note.title,
                    style: const TextStyle(
                      color: Colors.black,
                      fontFamily: 'Nunito',
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      height: 1.3,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: const Color(0xFF252525),
      body: SafeArea(
        child: Stack(
          children: [
            isMobile
                ? content
                : SingleChildScrollView(
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: content,
              ),
            ),
            Positioned(
              bottom: 49,
              right: 35,
              child: Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: FloatingActionButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/editor');
                  },
                  backgroundColor: const Color(0xFF252525),
                  elevation: 0,
                  shape: const CircleBorder(),
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopButton(IconData icon, VoidCallback onPressed) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF3B3B3B),
        borderRadius: BorderRadius.circular(15),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }
}