enum VisitEventType { entry, delivery, alert, family }

enum ServiceStatus { active, pending, expired }

enum PaymentStatus { completed, pending, failed }

enum MemberRole { admin, member, guest }

class VisitEvent {
  const VisitEvent({
    required this.id,
    required this.type,
    required this.person,
    required this.time,
    required this.date,
    required this.thumbnail,
    this.hasVideo = true,
    this.hasMotion = true,
    this.isAlarm = false,
  });

  final String id;
  final VisitEventType type;
  final String person;
  final String time;
  final String date;
  final String thumbnail;
  final bool hasVideo;
  final bool hasMotion;
  final bool isAlarm;
}

class VideoRecording {
  const VideoRecording({
    required this.id,
    required this.date,
    required this.time,
    required this.duration,
    required this.thumbnail,
    required this.size,
    this.hasMotion = false,
  });

  final String id;
  final String date;
  final String time;
  final String duration;
  final String thumbnail;
  final String size;
  final bool hasMotion;
}

class Service {
  const Service({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.period,
    required this.status,
    this.nextPayment,
  });

  final String id;
  final String name;
  final String description;
  final int price;
  final String period;
  final ServiceStatus status;
  final String? nextPayment;
}

class PaymentHistory {
  const PaymentHistory({
    required this.id,
    required this.service,
    required this.amount,
    required this.date,
    required this.status,
  });

  final String id;
  final String service;
  final int amount;
  final String date;
  final PaymentStatus status;
}

class FamilyMember {
  const FamilyMember({
    required this.id,
    required this.name,
    required this.role,
    required this.hasFaceRecognition,
    required this.canOpenDoor,
    required this.canViewArchive,
    required this.canManageAccess,
  });

  final String id;
  final String name;
  final MemberRole role;
  final bool hasFaceRecognition;
  final bool canOpenDoor;
  final bool canViewArchive;
  final bool canManageAccess;
}

class TemporaryAccess {
  const TemporaryAccess({
    required this.id,
    required this.guestName,
    required this.validUntil,
    required this.code,
    required this.used,
  });

  final String id;
  final String guestName;
  final String validUntil;
  final String code;
  final bool used;
}

const mockVisits = <VisitEvent>[
  VisitEvent(
    id: '1',
    type: VisitEventType.family,
    person: 'Анна Смирнова',
    time: '14:32',
    date: 'Сегодня',
    thumbnail:
        'https://images.unsplash.com/photo-1593964796002-ea7d8e999537?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmcm9udCUyMGRvb3IlMjBjYW1lcmElMjB2aWV3fGVufDF8fHx8MTc3MTc0MTI3M3ww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
  ),
  VisitEvent(
    id: '2',
    type: VisitEventType.delivery,
    person: 'Курьер Wildberries',
    time: '12:15',
    date: 'Сегодня',
    thumbnail:
        'https://images.unsplash.com/photo-1661443168753-d9f063da8c2c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxkZWxpdmVyeSUyMHBlcnNvbiUyMGRvb3JiZWxsfGVufDF8fHx8MTc3MTc4MzMwM3ww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
  ),
  VisitEvent(
    id: '3',
    type: VisitEventType.alert,
    person: 'Неизвестный',
    time: '09:45',
    date: 'Сегодня',
    thumbnail:
        'https://images.unsplash.com/photo-1599350686877-382a54114d2f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzZWN1cml0eSUyMGNhbWVyYSUyMGZvb3RhZ2V8ZW58MXx8fHwxNzcxNzgzMzAzfDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
    isAlarm: true,
  ),
  VisitEvent(
    id: '4',
    type: VisitEventType.family,
    person: 'Иван Петров',
    time: '18:20',
    date: 'Вчера',
    thumbnail:
        'https://images.unsplash.com/photo-1593964796002-ea7d8e999537?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmcm9udCUyMGRvb3IlMjBjYW1lcmElMjB2aWV3fGVufDF8fHx8MTc3MTc0MTI3M3ww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
  ),
  VisitEvent(
    id: '5',
    type: VisitEventType.entry,
    person: 'Гость',
    time: '15:10',
    date: 'Вчера',
    thumbnail:
        'https://images.unsplash.com/photo-1760799264625-2abcfe55e59c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxhcGFydG1lbnQlMjBidWlsZGluZyUyMGVudHJhbmNlfGVufDF8fHx8MTc3MTc4MzMwMnww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
  ),
  VisitEvent(
    id: '6',
    type: VisitEventType.delivery,
    person: 'Почта России',
    time: '11:30',
    date: '20 февраля',
    thumbnail:
        'https://images.unsplash.com/photo-1661443168753-d9f063da8c2c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxkZWxpdmVyeSUyMHBlcnNvbiUyMGRvb3JiZWxsfGVufDF8fHx8MTc3MTc4MzMwM3ww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
  ),
];

const mockRecordings = <VideoRecording>[
  VideoRecording(
    id: '1',
    date: '22 февраля',
    time: '14:30 - 14:45',
    duration: '15 мин',
    thumbnail:
        'https://images.unsplash.com/photo-1593964796002-ea7d8e999537?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmcm9udCUyMGRvb3IlMjBjYW1lcmElMjB2aWV3fGVufDF8fHx8MTc3MTc0MTI3M3ww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
    hasMotion: true,
    size: '45 МБ',
  ),
  VideoRecording(
    id: '2',
    date: '22 февраля',
    time: '12:00 - 12:30',
    duration: '30 мин',
    thumbnail:
        'https://images.unsplash.com/photo-1661443168753-d9f063da8c2c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxkZWxpdmVyeSUyMHBlcnNvbiUyMGRvb3JiZWxsfGVufDF8fHx8MTc3MTc4MzMwM3ww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
    hasMotion: true,
    size: '90 МБ',
  ),
  VideoRecording(
    id: '3',
    date: '22 февраля',
    time: '09:00 - 10:00',
    duration: '1 ч',
    thumbnail:
        'https://images.unsplash.com/photo-1599350686877-382a54114d2f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzZWN1cml0eSUyMGNhbWVyYSUyMGZvb3RhZ2V8ZW58MXx8fHwxNzcxNzgzMzAzfDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
    hasMotion: false,
    size: '180 МБ',
  ),
  VideoRecording(
    id: '4',
    date: '21 февраля',
    time: '18:00 - 19:00',
    duration: '1 ч',
    thumbnail:
        'https://images.unsplash.com/photo-1760799264625-2abcfe55e59c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxhcGFydG1lbnQlMjBidWlsZGluZyUyMGVudHJhbmNlfGVufDF8fHx8MTc3MTc4MzMwMnww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
    hasMotion: true,
    size: '180 МБ',
  ),
  VideoRecording(
    id: '5',
    date: '21 февраля',
    time: '15:00 - 15:20',
    duration: '20 мин',
    thumbnail:
        'https://images.unsplash.com/photo-1593964796002-ea7d8e999537?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmcm9udCUyMGRvb3IlMjBjYW1lcmElMjB2aWV3fGVufDF8fHx8MTc3MTc0MTI3M3ww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
    hasMotion: true,
    size: '60 МБ',
  ),
  VideoRecording(
    id: '6',
    date: '20 февраля',
    time: '11:00 - 12:00',
    duration: '1 ч',
    thumbnail:
        'https://images.unsplash.com/photo-1599350686877-382a54114d2f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzZWN1cml0eSUyMGNhbWVyYSUyMGZvb3RhZ2V8ZW58MXx8fHwxNzcxNzgzMzAzfDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
    hasMotion: false,
    size: '180 МБ',
  ),
];

const mockServices = <Service>[
  Service(
    id: '1',
    name: 'Видеонаблюдение',
    description: 'Архив 5 суток, детекция движения',
    price: 299,
    period: 'месяц',
    status: ServiceStatus.active,
    nextPayment: '15 марта',
  ),
  Service(
    id: '2',
    name: 'Распознавание лиц',
    description: 'Автоматическое распознавание членов семьи',
    price: 199,
    period: 'месяц',
    status: ServiceStatus.active,
    nextPayment: '15 марта',
  ),
  Service(
    id: '3',
    name: 'Облачное хранилище',
    description: 'Расширенное хранилище до 30 дней',
    price: 499,
    period: 'месяц',
    status: ServiceStatus.pending,
  ),
];

const mockPayments = <PaymentHistory>[
  PaymentHistory(
    id: '1',
    service: 'Видеонаблюдение',
    amount: 299,
    date: '15 февраля 2026',
    status: PaymentStatus.completed,
  ),
  PaymentHistory(
    id: '2',
    service: 'Распознавание лиц',
    amount: 199,
    date: '15 февраля 2026',
    status: PaymentStatus.completed,
  ),
  PaymentHistory(
    id: '3',
    service: 'Видеонаблюдение',
    amount: 299,
    date: '15 января 2026',
    status: PaymentStatus.completed,
  ),
  PaymentHistory(
    id: '4',
    service: 'Распознавание лиц',
    amount: 199,
    date: '15 января 2026',
    status: PaymentStatus.completed,
  ),
];

const mockMembers = <FamilyMember>[
  FamilyMember(
    id: '1',
    name: 'Анна Смирнова',
    role: MemberRole.admin,
    hasFaceRecognition: true,
    canOpenDoor: true,
    canViewArchive: true,
    canManageAccess: true,
  ),
  FamilyMember(
    id: '2',
    name: 'Иван Петров',
    role: MemberRole.member,
    hasFaceRecognition: true,
    canOpenDoor: true,
    canViewArchive: true,
    canManageAccess: false,
  ),
  FamilyMember(
    id: '3',
    name: 'Мария Иванова',
    role: MemberRole.member,
    hasFaceRecognition: false,
    canOpenDoor: true,
    canViewArchive: false,
    canManageAccess: false,
  ),
];

const mockTemporaryAccess = <TemporaryAccess>[
  TemporaryAccess(
    id: '1',
    guestName: 'Курьер Ozon',
    validUntil: '22 фев, 18:00',
    code: '1234',
    used: false,
  ),
  TemporaryAccess(
    id: '2',
    guestName: 'Мастер по ремонту',
    validUntil: '23 фев, 20:00',
    code: '5678',
    used: false,
  ),
  TemporaryAccess(
    id: '3',
    guestName: 'Гость',
    validUntil: '20 фев, 23:59',
    code: '9012',
    used: true,
  ),
];
