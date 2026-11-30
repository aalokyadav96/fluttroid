import 'dart:ui';

import 'package:material_ui/material_ui.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  bool _startMenuOpen = false;
  String? _openApp;
  final Set<String> _installedPackages = {'notes', 'calculator', 'files'};

  static const _catalog = [
    PackageInfo(
      'notes',
      'Notes',
      'A simple place for quick thoughts.',
      Icons.edit_note_rounded,
      Color(0xFF54C69B),
    ),
    PackageInfo(
      'calculator',
      'Calculator',
      'Fast everyday calculations.',
      Icons.calculate_rounded,
      Color(0xFF9B7AF7),
    ),
    PackageInfo(
      'files',
      'Files',
      'Browse your local Capuchin files.',
      Icons.folder_rounded,
      Color(0xFFF2B84B),
    ),
    PackageInfo(
      'weather',
      'Weather',
      'A beautiful five-day forecast.',
      Icons.cloud_rounded,
      Color(0xFF58A8F5),
    ),
    PackageInfo(
      'timer',
      'Timer',
      'Focus and countdown timers.',
      Icons.timer_rounded,
      Color(0xFFFF7C72),
    ),
  ];

  void _launchApp(String id) {
    setState(() {
      _openApp = id;
      _startMenuOpen = false;
    });
  }

  void _togglePackage(PackageInfo app) {
    setState(() {
      if (_installedPackages.contains(app.id)) {
        _installedPackages.remove(app.id);
        if (_openApp == app.id) _openApp = null;
      } else {
        _installedPackages.add(app.id);
      }
    });
  }

  Color _windowColor(String id) {
    if (id == 'store') return const Color(0xFF326CF6);
    if (id == 'settings') return const Color(0xFF64748B);
    return _catalog
        .firstWhere(
          (app) => app.id == id,
          orElse: () => const PackageInfo(
            'unknown',
            'App',
            '',
            Icons.apps_rounded,
            Color(0xFF326CF6),
          ),
        )
        .color;
  }

  String _windowTitle(String id) {
    if (id == 'store') return 'Package Store';
    if (id == 'settings') return 'Settings';
    return _catalog
        .firstWhere(
          (app) => app.id == id,
          orElse: () => const PackageInfo(
            'unknown',
            'App',
            '',
            Icons.apps_rounded,
            Color(0xFF326CF6),
          ),
        )
        .name;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _DesktopBackground(
            onLaunch: _launchApp,
            installed: _installedPackages,
            catalog: _catalog,
          ),
          if (_openApp != null)
            _AppWindow(
              title: _windowTitle(_openApp!),
              color: _windowColor(_openApp!),
              onClose: () => setState(() => _openApp = null),
              child: _buildApp(_openApp!),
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
                    child: Container(
                      height: 380,
                      decoration: BoxDecoration(
                        color: const Color(0xF2EEF3F8),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: Colors.white70),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x4D000000),
                            blurRadius: 24,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Start',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Pinned',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 12),
                            Expanded(
                              child: GridView.count(
                                crossAxisCount: 4,
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 8,
                                children: _catalog
                                    .where(
                                      (app) =>
                                          _installedPackages.contains(app.id),
                                    )
                                    .map((app) {
                                      return _PinnedApp(
                                        app: app,
                                        onTap: () => _launchApp(app.id),
                                      );
                                    })
                                    .toList(),
                              ),
                            ),
                            const Divider(),
                            const Row(
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  child: Icon(Icons.person_rounded),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'Capuchin User',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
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
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x4D000000),
                          blurRadius: 18,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _StartButton(
                          open: _startMenuOpen,
                          onTap: () =>
                              setState(() => _startMenuOpen = !_startMenuOpen),
                        ),
                        const SizedBox(width: 8),
                        _DockButton(
                          icon: Icons.folder_rounded,
                          onTap: () => _launchApp('files'),
                        ),
                        _DockButton(
                          icon: Icons.edit_note_rounded,
                          onTap: () => _launchApp('notes'),
                        ),
                        _DockButton(
                          icon: Icons.storefront_rounded,
                          onTap: () => _launchApp('store'),
                        ),
                        _DockButton(
                          icon: Icons.settings_rounded,
                          onTap: () => _launchApp('settings'),
                        ),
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

  Widget _buildApp(String id) {
    switch (id) {
      case 'notes':
        return const NotesApp();
      case 'calculator':
        return const CalculatorApp();
      case 'files':
        return const FilesApp();
      case 'weather':
        return const WeatherApp();
      case 'timer':
        return const TimerApp();
      case 'store':
        return PackageStore(
          catalog: _catalog,
          installed: _installedPackages,
          onToggle: _togglePackage,
          onLaunch: _launchApp,
        );
      case 'settings':
        return const SettingsApp();
      default:
        return const Center(child: Text('App not found'));
    }
  }
}

class PackageInfo {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;

  const PackageInfo(
    this.id,
    this.name,
    this.description,
    this.icon,
    this.color,
  );
}

class _DesktopBackground extends StatelessWidget {
  final void Function(String) onLaunch;
  final Set<String> installed;
  final List<PackageInfo> catalog;

  const _DesktopBackground({
    required this.onLaunch,
    required this.installed,
    required this.catalog,
  });

  @override
  Widget build(BuildContext context) {
    final apps = [
      _DesktopApp(
        'Notes',
        'Write and remember',
        Icons.edit_note_rounded,
        const Color(0xFF54C69B),
        'notes',
      ),
      _DesktopApp(
        'Files',
        'Browse documents',
        Icons.folder_rounded,
        const Color(0xFFF2B84B),
        'files',
      ),
      _DesktopApp(
        'Calculator',
        'Calculate quickly',
        Icons.calculate_rounded,
        const Color(0xFF9B7AF7),
        'calculator',
      ),
      _DesktopApp(
        'Package Store',
        'Discover mini-apps',
        Icons.storefront_rounded,
        const Color(0xFF326CF6),
        'store',
      ),
    ];

    return Container(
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
                  IconButton.filledTonal(
                    onPressed: () {},
                    icon: const Icon(Icons.search_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white24,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(48, 48),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth > 720;
                    return GridView.builder(
                      itemCount: apps.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: wide ? 4 : 2,
                        mainAxisSpacing: 14,
                        crossAxisSpacing: 14,
                        childAspectRatio: wide ? 1.45 : 1.25,
                      ),
                      itemBuilder: (context, index) {
                        final app = apps[index];
                        return InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => onLaunch(app.id),
                          child: Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.22),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: app.color,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(app.icon, color: Colors.white),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      app.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      app.subtitle,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesktopApp {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String id;

  const _DesktopApp(this.title, this.subtitle, this.icon, this.color, this.id);
}

class _AppWindow extends StatelessWidget {
  final String title;
  final Color color;
  final Widget child;
  final VoidCallback onClose;

  const _AppWindow({
    required this.title,
    required this.color,
    required this.child,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 92),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760, maxHeight: 620),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Material(
              color: const Color(0xFFF8FAFC),
              child: Column(
                children: [
                  Container(
                    height: 52,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    color: color,
                    child: Row(
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: onClose,
                          icon: const Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                          ),
                          tooltip: 'Close',
                        ),
                      ],
                    ),
                  ),
                  Expanded(child: child),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PackageStore extends StatefulWidget {
  final List<PackageInfo> catalog;
  final Set<String> installed;
  final void Function(PackageInfo) onToggle;
  final void Function(String) onLaunch;

  const PackageStore({
    super.key,
    required this.catalog,
    required this.installed,
    required this.onToggle,
    required this.onLaunch,
  });

  @override
  State<PackageStore> createState() => _PackageStoreState();
}

class _PackageStoreState extends State<PackageStore> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final apps = widget.catalog
        .where((app) => app.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search packages',
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: apps.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final app = apps[index];
                final installed = widget.installed.contains(app.id);
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: app.color,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(app.icon, color: Colors.white),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              app.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              app.description,
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (installed)
                        TextButton(
                          onPressed: () => widget.onLaunch(app.id),
                          child: const Text('Open'),
                        ),
                      FilledButton(
                        onPressed: () => widget.onToggle(app),
                        style: FilledButton.styleFrom(
                          backgroundColor: installed
                              ? const Color(0xFFE2E8F0)
                              : app.color,
                          foregroundColor: installed
                              ? const Color(0xFF475569)
                              : Colors.white,
                        ),
                        child: Text(installed ? 'Remove' : 'Install'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class NotesApp extends StatefulWidget {
  const NotesApp({super.key});
  @override
  State<NotesApp> createState() => _NotesAppState();
}

class _NotesAppState extends State<NotesApp> {
  final _controller = TextEditingController();
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: const InputDecoration(
                hintText: 'Write a note...',
                border: InputBorder.none,
              ),
            ),
          ),
          Row(
            children: [
              const Spacer(),
              if (_saved)
                const Text('Saved', style: TextStyle(color: Color(0xFF64748B))),
              const SizedBox(width: 10),
              FilledButton.icon(
                onPressed: () => setState(() => _saved = true),
                icon: const Icon(Icons.save_rounded),
                label: const Text('Save'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});
  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String _value = '0';

  void _press(String key) {
    setState(() {
      if (key == 'C') {
        _value = '0';
      } else if (key == '=') {
        try {
          final expression = _value.replaceAll('×', '*').replaceAll('÷', '/');
          final result = _evaluate(expression);
          _value = result;
        } catch (_) {
          _value = 'Error';
        }
      } else {
        _value = _value == '0' ? key : _value + key;
      }
    });
  }

  String _evaluate(String expression) {
    for (final op in ['+', '-', '*', '/']) {
      if (expression.contains(op)) {
        final index = expression.indexOf(op);
        final left = double.parse(expression.substring(0, index));
        final right = double.parse(expression.substring(index + 1));
        final result = switch (op) {
          '+' => left + right,
          '-' => left - right,
          '*' => left * right,
          '/' => left / right,
          _ => 0.0,
        };
        return result == result.roundToDouble()
            ? result.toStringAsFixed(0)
            : result.toStringAsFixed(4);
      }
    }
    return expression;
  }

  @override
  Widget build(BuildContext context) {
    const keys = [
      '7',
      '8',
      '9',
      '÷',
      '4',
      '5',
      '6',
      '×',
      '1',
      '2',
      '3',
      '-',
      'C',
      '0',
      '=',
      '+',
    ];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            height: 90,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              _value,
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: keys.map((key) {
                final isResult = key == '=';
                return FilledButton(
                  onPressed: () => _press(key),
                  style: FilledButton.styleFrom(
                    backgroundColor: isResult
                        ? const Color(0xFF326CF6)
                        : const Color(0xFFE8EEF7),
                    foregroundColor: const Color(0xFF334155),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    key,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class FilesApp extends StatelessWidget {
  const FilesApp({super.key});
  @override
  Widget build(BuildContext context) {
    final files = [
      ('Documents', Icons.description_rounded),
      ('Pictures', Icons.photo_library_rounded),
      ('Downloads', Icons.download_rounded),
      ('Projects', Icons.folder_special_rounded),
    ];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: GridView.builder(
        itemCount: files.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2,
        ),
        itemBuilder: (_, index) => Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              Icon(files[index].$2, color: const Color(0xFF326CF6)),
              const SizedBox(width: 10),
              Text(
                files[index].$1,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.cloud_rounded, size: 88, color: Color(0xFF58A8F5)),
          SizedBox(height: 12),
          Text(
            '24°',
            style: TextStyle(fontSize: 52, fontWeight: FontWeight.w700),
          ),
          Text('Partly cloudy'),
        ],
      ),
    );
  }
}

class TimerApp extends StatelessWidget {
  const TimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer_rounded, size: 70, color: Color(0xFFFF7C72)),
          SizedBox(height: 12),
          Text(
            '25:00',
            style: TextStyle(fontSize: 48, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class SettingsApp extends StatelessWidget {
  const SettingsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        ListTile(
          leading: Icon(Icons.palette_rounded),
          title: Text('Appearance'),
          subtitle: Text('Theme and wallpaper'),
        ),
        ListTile(
          leading: Icon(Icons.notifications_rounded),
          title: Text('Notifications'),
          subtitle: Text('Alerts and banners'),
        ),
        ListTile(
          leading: Icon(Icons.security_rounded),
          title: Text('Privacy'),
          subtitle: Text('Permissions and security'),
        ),
      ],
    );
  }
}

class _PinnedApp extends StatelessWidget {
  final PackageInfo app;
  final VoidCallback onTap;
  const _PinnedApp({required this.app, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: app.color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(app.icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 6),
          Text(
            app.name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11),
          ),
        ],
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
    return InkWell(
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
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 3,
              crossAxisSpacing: 3,
              physics: const NeverScrollableScrollPhysics(),
              children: List.generate(
                4,
                (_) => Container(color: const Color(0xFF326CF6)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DockButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _DockButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 46,
        height: 46,
        margin: const EdgeInsets.only(right: 2),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: const Color(0xFF64748B)),
      ),
    );
  }
}
