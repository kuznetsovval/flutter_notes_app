import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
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
          padding: const EdgeInsets.fromLTRB(22.0, 51.0, 25.0, 42.0),
          child: Row(
            children: [
              _buildTopButton(Icons.arrow_back_ios_new, () {
                Navigator.pop(context);
              }),
              const SizedBox(width: 16),
              const Text(
                'Settings',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Nunito',
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              _buildTopButton(Icons.info_outline, () {
                Navigator.pushNamed(context, '/settings/info');
              }),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            children: [
              const SizedBox(height: 10),
              _SettingsRow(
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                trailing: Switch(
                  value: true,
                  onChanged: (bool value) {},
                  activeColor: Colors.white,
                  activeTrackColor: const Color(0xFF3B3B3B),
                  inactiveThumbColor: Colors.grey,
                  inactiveTrackColor: Colors.black26,
                ),
              ),
              const Divider(color: Color(0xFF3B3B3B), height: 32, thickness: 1),
              _SettingsRow(
                icon: Icons.sort_rounded,
                title: 'Sort by',
                trailing: Row(
                  children: const [
                    Text(
                      'Date',
                      style: TextStyle(
                        color: Colors.white70,
                        fontFamily: 'Nunito',
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_ios_rounded, color: Colors.white70, size: 16),
                  ],
                ),
              ),
              const Divider(color: Color(0xFF3B3B3B), height: 32, thickness: 1),
              _SettingsRow(
                icon: Icons.format_size_rounded,
                title: 'Font size',
                trailing: Row(
                  children: const [
                    Text(
                      'Medium',
                      style: TextStyle(
                        color: Colors.white70,
                        fontFamily: 'Nunito',
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_ios_rounded, color: Colors.white70, size: 16),
                  ],
                ),
              ),
              const Divider(color: Color(0xFF3B3B3B), height: 32, thickness: 1),
              const _SettingsRow(
                icon: Icons.backup_outlined,
                title: 'Backup notes',
                trailing: Icon(Icons.arrow_forward_ios_rounded, color: Colors.white70, size: 16),
              ),
            ],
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

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget trailing;

  const _SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 16),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Spacer(),
          trailing,
        ],
      ),
    );
  }
}