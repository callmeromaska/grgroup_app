import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final _controller = TextEditingController();
  final List<_Message> _messages = [
    const _Message(fromOperator: true, text: 'Здравствуйте! Чем можем помочь?'),
    const _Message(fromOperator: false, text: 'Нужна запись с камеры за вчера.'),
    const _Message(fromOperator: true, text: 'Уточните время и камеру, я подготовлю ссылку.'),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_Message(fromOperator: false, text: text));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Поддержка', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
          const SizedBox(height: 4),
          const Text('Чат с оператором и быстрые ответы', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.only(bottom: 10),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[_messages.length - 1 - index];
                final align = message.fromOperator ? CrossAxisAlignment.start : CrossAxisAlignment.end;
                final color = message.fromOperator
                    ? AppColors.surface
                    : AppColors.purple.withOpacity(0.5);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    crossAxisAlignment: align,
                    children: [
                      Container(
                        constraints: const BoxConstraints(maxWidth: 320),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(message.text),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          GlassCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Частые вопросы', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                const _FaqItem(q: 'Как скачать запись?', a: 'Откройте Видеонаблюдение, выберите камеру и временной диапазон.'),
                const _FaqItem(q: 'Как добавить гостя?', a: 'В разделе Доступ создайте временный код или добавьте гостя.'),
                const _FaqItem(q: 'Нет уведомлений о движении', a: 'Проверьте детекцию на Домофоне и пуш-уведомления в Настройках.'),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  minLines: 1,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Напишите сообщение оператору',
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _send,
                style: ElevatedButton.styleFrom(minimumSize: const Size(56, 56)),
                child: const Icon(Icons.send),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _Message {
  const _Message({required this.fromOperator, required this.text});
  final bool fromOperator;
  final String text;
}

class _FaqItem extends StatelessWidget {
  const _FaqItem({required this.q, required this.a});
  final String q;
  final String a;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(q, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
          const SizedBox(height: 2),
          Text(a, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }
}
