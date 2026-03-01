import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  bool motionAlerts = true;
  bool darkMode = false;
  bool autoRecord = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const Text('Настройки', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
          const SizedBox(height: 4),
          const Text('Параметры приложения', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 14),
          const _SectionTitle('Аккаунт'),
          GlassCard(
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(colors: [AppColors.purple, Color(0xFF9D4EDD)]),
                  ),
                  child: const Center(
                    child: Text('АС', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Анна Смирнова', style: TextStyle(fontWeight: FontWeight.w700)),
                      SizedBox(height: 4),
                      Text('anna@example.com', style: TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.textSecondary),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _SectionTitle('Уведомления'),
          GlassCard(
            child: Column(
              children: [
                _SwitchTile(
                  icon: Icons.notifications_active_outlined,
                  title: 'Push-уведомления',
                  subtitle: 'О событиях и звонках',
                  value: notifications,
                  onChanged: (v) => setState(() => notifications = v),
                ),
                const Divider(height: 1),
                _SwitchTile(
                  icon: Icons.motion_photos_on_outlined,
                  title: 'Оповещения о движении',
                  subtitle: 'При детекции активности',
                  value: motionAlerts,
                  onChanged: (v) => setState(() => motionAlerts = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _SectionTitle('Видео'),
          GlassCard(
            child: Column(
              children: [
                _SwitchTile(
                  icon: Icons.videocam_outlined,
                  title: 'Автозапись',
                  subtitle: 'Непрерывная запись 24/7',
                  value: autoRecord,
                  onChanged: (v) => setState(() => autoRecord = v),
                ),
                const Divider(height: 1),
                _ActionTile(
                  icon: Icons.high_quality_outlined,
                  title: 'Качество видео',
                  subtitle: 'HD 720p',
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _SectionTitle('Приложение'),
          GlassCard(
            child: Column(
              children: [
                _SwitchTile(
                  icon: Icons.nightlight_round,
                  title: 'Тёмная тема',
                  subtitle: 'Недоступно в этой версии',
                  value: darkMode,
                  onChanged: null,
                ),
                const Divider(height: 1),
                Opacity(
                  opacity: 0.4,
                  child: IgnorePointer(
                    child: _ActionTile(
                      icon: Icons.widgets_outlined,
                      title: 'Виджет рабочего стола',
                      subtitle: 'Недоступно в этой версии',
                      onTap: () {},
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _SectionTitle('Безопасность'),
          GlassCard(
            child: _ActionTile(
              icon: Icons.shield_outlined,
              title: 'Пароль и безопасность',
              subtitle: 'Изменить пароль',
              onTap: () {},
            ),
          ),
          const SizedBox(height: 18),
          const Center(
            child: Column(
              children: [
                Text('Версия 2.3.1', style: TextStyle(color: AppColors.textSecondary)),
                SizedBox(height: 4),
                Text('© 2026 Smart Home', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout),
            label: const Text('Выйти из аккаунта'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, letterSpacing: 0.4),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: AppColors.textSecondary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textSecondary)),
        trailing: Switch(value: value, onChanged: onChanged),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: ListTile(
          leading: Icon(icon, color: AppColors.textSecondary),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textSecondary)),
          trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
