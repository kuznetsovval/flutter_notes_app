import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

class DeletedNoteItem {
  final String title;

  DeletedNoteItem({required this.title});
}

class TrashScreen extends StatefulWidget {
  const TrashScreen({super.key});

  @override
  _TrashScreenState createState() => _TrashScreenState();
}

class _TrashScreenState extends State<TrashScreen> {
  final List<DeletedNoteItem> deletedNotes = [
    DeletedNoteItem(title: 'Old grocery list\n(milk, bread...)'),
    DeletedNoteItem(title: 'YouTube video ideas\n(that I never filmed)'),
    DeletedNoteItem(title: 'Draft email to the boss'),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);

    Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22.0, 51.0, 25.0, 24.0),
          child: Row(
            children: [
              _buildTopButton(Icons.arrow_back_ios_new, () {
                Navigator.pop(context);
              }),
              const SizedBox(width: 16),
              const Text(
                'Trash',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Nunito',
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.restore, color: Colors.white70, size: 20),
                label: const Text(
                  'Restore all',
                  style: TextStyle(
                    color: Colors.white70,
                    fontFamily: 'Nunito',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerLeft,
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.delete_sweep, color: Color(0xFFFF6961), size: 20),
                label: const Text(
                  'Clear all',
                  style: TextStyle(
                    color: Color(0xFFFF6961),
                    fontFamily: 'Nunito',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerRight,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(24.0, 0, 24.0, 40.0),
            itemCount: deletedNotes.length,
            separatorBuilder: (context, index) => const SizedBox(height: 20),
            itemBuilder: (context, index) {
              final note = deletedNotes[index];

              return Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF3B3B3B),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        note.title,
                        style: const TextStyle(
                          color: Colors.white54,
                          fontFamily: 'Nunito',
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          height: 1.3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: const Icon(Icons.restore_page_outlined, color: Colors.white, size: 24),
                        ),
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: () {},
                          child: const Icon(Icons.delete_forever, color: Color(0xFFFF6961), size: 24),
                        ),
                      ],
                    ),
                  ],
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
        child: isMobile
            ? content
            : SizedBox(
          height: MediaQuery.of(context).size.height,
          child: content,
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
        icon: Icon(icon, color: Colors.white, size: 24),
        onPressed: onPressed,
      ),
    );
  }
}