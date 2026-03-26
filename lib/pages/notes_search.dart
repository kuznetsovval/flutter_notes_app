import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);

    Widget content = Stack(
      children: [
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/background_picture.png',
                height: 200,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(27.0, 51.0, 27.0, 0),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF3B3B3B),
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                textAlignVertical: TextAlignVertical.center,
                style: const TextStyle(color: Colors.white),
                cursorColor: Colors.white,
                decoration: const InputDecoration(
                  hintText: 'Search by the keyword...',
                  hintStyle: TextStyle(color: Color(0xFFCCCCCC)),
                  contentPadding: EdgeInsets.fromLTRB(38.0, 12.0, 0, 12.0),
                  border: InputBorder.none,
                  suffixIconConstraints: BoxConstraints(
                    minHeight: 50,
                  ),
                  suffixIcon: Padding(
                    padding: EdgeInsets.fromLTRB(0, 0, 20.0, 0),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: const Color(0xFF252525),
      body: isMobile
          ? content
          : SizedBox(
        height: MediaQuery.of(context).size.height,
        child: content,
      ),
    );
  }
}