import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalMonthly = mockServices
        .where((s) => s.status == ServiceStatus.active)
        .fold<int>(0, (sum, s) => sum + s.price);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const Text('Оплата услуг', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
          const SizedBox(height: 4),
          const Text('Управление подписками', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 14),
          GlassCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Ежемесячный платёж',
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    Icon(Icons.credit_card, color: Colors.white70),
                  ],
                ),
                const SizedBox(height: 8),
                Text('$totalMonthly ₽',
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                const Text('Следующее списание 15 марта',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Text('Активные услуги', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 10),
          ...mockServices.map((service) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(_iconFor(service.status), color: _statusColor(service.status)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(service.name,
                                    style: const TextStyle(fontWeight: FontWeight.w700)),
                                const SizedBox(height: 4),
                                Text(service.description,
                                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${service.price} ₽',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                              Text('/${service.period}',
                                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                            ],
                          ),
                          _StatusBadge(service.status),
                        ],
                      ),
                      if (service.nextPayment != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text('Следующий платёж: ${service.nextPayment}',
                              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        ),
                      if (service.status == ServiceStatus.pending)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: ElevatedButton(
                            onPressed: () {},
                            child: const Text('Оплатить'),
                          ),
                        ),
                    ],
                  ),
                ),
              )),
          const SizedBox(height: 16),
          const Text('Способ оплаты', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 10),
          GlassCard(
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const LinearGradient(colors: [AppColors.purple, Color(0xFF9D4EDD)]),
                  ),
                  child: const Icon(Icons.credit_card, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('•••• 4242', style: TextStyle(fontWeight: FontWeight.w700)),
                      SizedBox(height: 2),
                      Text('Visa Classic', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    ],
                  ),
                ),
                OutlinedButton(onPressed: () {}, child: const Text('Изменить')),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('История платежей', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 10),
          ...mockPayments.map((payment) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlassCard(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(payment.service, style: const TextStyle(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Text(payment.date,
                              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('${payment.amount} ₽',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 2),
                          _PaymentBadge(payment.status),
                        ],
                      ),
                    ],
                  ),
                ),
              )),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

IconData _iconFor(ServiceStatus status) {
  switch (status) {
    case ServiceStatus.active:
      return Icons.check_circle;
    case ServiceStatus.pending:
      return Icons.timer_outlined;
    case ServiceStatus.expired:
      return Icons.error_outline;
  }
}

Color _statusColor(ServiceStatus status) {
  switch (status) {
    case ServiceStatus.active:
      return Colors.greenAccent;
    case ServiceStatus.pending:
      return Colors.orangeAccent;
    case ServiceStatus.expired:
      return Colors.redAccent;
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge(this.status);
  final ServiceStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _statusColor(status).withOpacity(0.18),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        switch (status) {
          ServiceStatus.active => 'Активна',
          ServiceStatus.pending => 'Ожидает оплаты',
          ServiceStatus.expired => 'Истекла',
        },
        style: TextStyle(fontSize: 12, color: _statusColor(status)),
      ),
    );
  }
}

class _PaymentBadge extends StatelessWidget {
  const _PaymentBadge(this.status);
  final PaymentStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      PaymentStatus.completed => Colors.greenAccent,
      PaymentStatus.pending => Colors.orangeAccent,
      PaymentStatus.failed => Colors.redAccent,
    };
    final label = switch (status) {
      PaymentStatus.completed => 'Оплачено',
      PaymentStatus.pending => 'В обработке',
      PaymentStatus.failed => 'Ошибка',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.18),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(label, style: TextStyle(fontSize: 12, color: color)),
    );
  }
}
