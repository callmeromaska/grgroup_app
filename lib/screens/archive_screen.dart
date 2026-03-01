import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class ArchiveScreen extends StatelessWidget {
  const ArchiveScreen({super.key});

  static const _cameras = [
    (
      'Камера этажа 1',
      'Этаж 1',
      'https://bigfoto.name/photo/uploads/posts/2023-09/1695508842_bigfoto-name-p-podezd-v-elitnom-dome-18.jpg' // подъезд / этаж
    ),
    (
      'Двор',
      'Улица',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVvjkpI5nFz10yWUUO1XJeh9DiCJ5e6bV6vw&s' // двор
    ),
    (
      'Паркинг',
      'Подземный',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrfQoaqO8XFG8NTrGcp3GLamK3L9sxX3hzow&s' // паркинг
    ),
    (
      'Холл',
      'Входная группа',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmQ8Er0sjriDZg54R86HC0WMtIzkehrUP9Vg&s' // лобби
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Видеонаблюдение',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
          ),
          const SizedBox(height: 4),
          const Text(
            'Живые потоки с камер: 2 в ряд, листай вниз',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemCount: _cameras.length,
              itemBuilder: (context, index) {
                final cam = _cameras[index];
                return GlassCard(
                  padding: EdgeInsets.zero,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Image.network(cam.$3, fit: BoxFit.cover),
                        ),
                        Positioned(
                          top: 10,
                          right: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.55),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.circle, size: 10, color: Colors.redAccent),
                                SizedBox(width: 6),
                                Text('LIVE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(cam.$1,
                                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                                const SizedBox(height: 2),
                                Text(cam.$2,
                                    style:
                                        const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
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
