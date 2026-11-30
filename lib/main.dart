import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF326CF6)),
      ),
      home: const DesktopHome(),
    );
  }
}

class DesktopHome extends StatefulWidget {
  const DesktopHome({super.key});

  @override
  State<DesktopHome> createState() => _DesktopHomeState();
}

class _DesktopHomeState extends State<DesktopHome> {
  bool _startMenuOpen = false;
  int _selectedIndex = 0;

  void _toggleStartMenu() {
    setState(() => _startMenuOpen = !_startMenuOpen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0B1636), Color(0xFF183E78), Color(0xFF4C87C7)],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 28, 28, 92),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Good morning',
                                style: TextStyle(color: Colors.white70, fontSize: 16),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Welcome to Capuchin',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _SearchButton(),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth > 720;
                          return GridView.count(
                            crossAxisCount: wide ? 4 : 2,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            childAspectRatio: wide ? 1.45 : 1.25,
                            children: const [
                              _DesktopCard(title: 'Projects', subtitle: '8 items', icon: Icons.folder_rounded, color: Color(0xFFF2B84B)),
                              _DesktopCard(title: 'Notes', subtitle: '12 notes', icon: Icons.description_rounded, color: Color(0xFF5AA7FF)),
                              _DesktopCard(title: 'Photos', subtitle: '24 photos', icon: Icons.photo_library_rounded, color: Color(0xFF9B7AF7)),
                              _DesktopCard(title: 'Settings', subtitle: 'Preferences', icon: Icons.tune_rounded, color: Color(0xFF54C69B)),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          AnimatedPositioned(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            left: 16,
            right: 16,
            bottom: _startMenuOpen ? 88 : -420,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    blendMode: BlendMode.srcOver,
                    child: Container(
                      height: 380,
                      decoration: BoxDecoration(
                        color: const Color(0xF2EEF3F8),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: Colors.white70),
                        boxShadow: const [BoxShadow(color: Color(300000000), blurRadius: 24, offset: Offset(0, 10))],
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Start', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                            SizedBox(height: 18),
                            Text('Pinned', style: TextStyle(fontWeight: FontWeight.w600)),
                            SizedBox(height: 12),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  _PinnedApp(label: 'Browser', icon: Icons.public_rounded, color: Color(0xFF4C8DF6)),
                                  _PinnedApp(label: 'Files', icon: Icons.folder_rounded, color: Color(0xFFF2B84B)),
                                  _PinnedApp(label: 'Photos', icon: Icons.photo_rounded, color: Color(0xFF9B7AF7)),
                                  _PinnedApp(label: 'Notes', icon: Icons.edit_note_rounded, color: Color(0xFF54C69B)),
                                ],
                              ),
                            ),
                            Divider(),
                            Row(
                              children: [
                                CircleAvatar(radius: 18, child: Icon(Icons.person_rounded)),
                                SizedBox(width: 10),
                                Expanded(child: Text('User', style: TextStyle(fontWeight: FontWeight.w600))),
                                Icon(Icons.power_settings_new_rounded),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    height: 62,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xD9FFFFFF),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white70),
                      boxShadow: const [BoxShadow(color: Color(300000000), blurRadius: 18, offset: Offset(0, 5))],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _StartButton(open: _startMenuOpen, onTap: _toggleStartMenu),
                        const SizedBox(width: 8),
                        _DockButton(icon: Icons.search_rounded, selected: _selectedIndex == 1, onTap: () => setState(() => _selectedIndex = 1)),
                        _DockButton(icon: Icons.folder_rounded, selected: _selectedIndex == 2, onTap: () => setState(() => _selectedIndex = 2)),
                        _DockButton(icon: Icons.settings_rounded, selected: _selectedIndex == 3, onTap: () => setState(() => _selectedIndex = 3)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: () {},
      icon: const Icon(Icons.search_rounded),
      style: IconButton.styleFrom(
        backgroundColor: Colors.white24,
        foregroundColor: Colors.white,
        minimumSize: const Size(48, 48),
      ),
    );
  }
}

class _DesktopCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _DesktopCard({required this.title, required this.subtitle, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white.withValues(alpha: 0.14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.22)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: Colors.white, size: 25),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StartButton extends StatelessWidget {
  final bool open;
  final VoidCallback onTap;

  const _StartButton({required this.open, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Start',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: open ? const Color(0xFFE3ECFF) : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Center(child: _WindowsMark()),
        ),
      ),
    );
  }
}

class _WindowsMark extends StatelessWidget {
  const _WindowsMark();

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF326CF6);
    return const SizedBox(
      width: 24,
      height: 24,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [_Pane(), _Pane()]),
          Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [_Pane(), _Pane()]),
        ],
      ),
    );
  }
}

class _Pane extends StatelessWidget {
  const _Pane();

  @override
  Widget build(BuildContext context) {
    return Container(width: 10.5, height: 10.5, color: const Color(0xFF326CF6));
  }
}

class _DockButton extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _DockButton({required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 46,
        height: 46,
        margin: const EdgeInsets.only(right: 2),
        decoration: BoxDecoration(
          color: selected ? const Color(0x1A326CF6) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: selected ? const Color(0xFF326CF6) : const Color(0xFF64748B)),
      ),
    );
  }
}

class _PinnedApp extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const _PinnedApp({required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
          child: Icon(icon, color: Colors.white, size: 30),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
