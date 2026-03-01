import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class AccessScreen extends StatefulWidget {
  const AccessScreen({super.key});

  @override
  State<AccessScreen> createState() => _AccessScreenState();
}

class _AccessScreenState extends State<AccessScreen> {
  String? _uploadingId;

  Future<void> _uploadFace(String id) async {
    setState(() => _uploadingId = id);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _uploadingId = null);
  }

  Color _roleColor(MemberRole role) {
    switch (role) {
      case MemberRole.admin:
        return Colors.orangeAccent;
      case MemberRole.member:
        return AppColors.purple;
      case MemberRole.guest:
        return Colors.white;
    }
  }

  String _roleLabel(MemberRole role) {
    switch (role) {
      case MemberRole.admin:
        return 'Администратор';
      case MemberRole.member:
        return 'Член семьи';
      case MemberRole.guest:
        return 'Гость';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const Text(
            'Управление доступом',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
          ),
          const SizedBox(height: 4),
          const Text('Семья и временные гости', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 14),
          const Text('Члены семьи', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 10),
          ...mockMembers.map((member) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: AppColors.purple.withOpacity(0.25),
                            child: Text(
                              member.name
                                  .split(' ')
                                  .where((p) => p.isNotEmpty)
                                  .map((p) => p[0])
                                  .take(2)
                                  .join(),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(member.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.purple.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    _roleLabel(member.role),
                                    style: TextStyle(fontSize: 12, color: _roleColor(member.role)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _PermissionChip('Открытие двери', member.canOpenDoor),
                          _PermissionChip('Просмотр архива', member.canViewArchive),
                          _PermissionChip('Распознавание', member.hasFaceRecognition),
                          _PermissionChip('Управление', member.canManageAccess),
                        ],
                      ),
                      const SizedBox(height: 10),
                      if (!member.hasFaceRecognition)
                        OutlinedButton.icon(
                          onPressed: _uploadingId == member.id ? null : () => _uploadFace(member.id),
                          icon: const Icon(Icons.upload, size: 18),
                          label: Text(_uploadingId == member.id ? 'Загрузка...' : 'Загрузить фото для распознавания'),
                        )
                      else
                        Row(
                          children: const [
                            Icon(Icons.verified, size: 18, color: Colors.greenAccent),
                            SizedBox(width: 6),
                            Text('Распознавание лица настроено', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                    ],
                  ),
                ),
              )),
          const SizedBox(height: 6),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.person_add_alt_1),
            label: const Text('Добавить члена семьи'),
          ),
          const SizedBox(height: 18),
          const Text('Временный доступ', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 10),
          ...mockTemporaryAccess.map((access) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(access.guestName, style: const TextStyle(fontWeight: FontWeight.w700)),
                              const SizedBox(height: 4),
                              Text('До ${access.validUntil}',
                                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: access.used
                                  ? Colors.white10
                                  : AppColors.purple.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Text(
                              access.used ? 'Использован' : 'Активен',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.purpleDark.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.shield, size: 18, color: AppColors.textSecondary),
                            const SizedBox(width: 10),
                            Text('Код: ${access.code}',
                                style: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1.2)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.schedule),
            label: const Text('Создать временный код'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _PermissionChip extends StatelessWidget {
  const _PermissionChip(this.label, this.enabled);
  final String label;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: enabled ? AppColors.purple.withOpacity(0.25) : Colors.white10,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            enabled ? Icons.check_circle : Icons.circle_outlined,
            size: 16,
            color: enabled ? Colors.greenAccent : AppColors.textSecondary,
          ),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
