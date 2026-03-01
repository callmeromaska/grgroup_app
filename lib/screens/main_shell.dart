import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/glass_card.dart';
import 'home_screen.dart';
import 'history_screen.dart';
import 'archive_screen.dart';
import 'access_screen.dart';
import 'support_screen.dart';
import 'settings_screen.dart';

enum AppPage { home, history, archive, access, support, settings }

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  late final List<Widget> _pages;

  static const _navItems = [
    (AppPage.home, Icons.home_outlined, 'Домофон'),
    (AppPage.history, Icons.history, 'История'),
    (AppPage.archive, Icons.videocam_outlined, 'Видеонаблюдение'),
    (AppPage.access, Icons.group_outlined, 'Доступ'),
    (AppPage.support, Icons.headset_mic, 'Поддержка'),
    (AppPage.settings, Icons.settings_outlined, 'Настройки'),
  ];

  @override
  void initState() {
    super.initState();
    _pages = const [
      HomeScreen(),
      HistoryScreen(),
      ArchiveScreen(),
      AccessScreen(),
      SupportScreen(),
      SettingsScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const AnimatedBackground(),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex,
                    children: _pages,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (var i = 0; i < _navItems.length; i++)
                          _NavItem(
                            icon: _navItems[i].$2,
                            label: _navItems[i].$3,
                            isActive: i == _currentIndex,
                            onTap: () => setState(() => _currentIndex = i),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.purple : AppColors.textSecondary;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 22, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: color,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
