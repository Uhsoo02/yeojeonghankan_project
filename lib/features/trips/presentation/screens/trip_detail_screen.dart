import 'package:flutter/material.dart';

class TripDetailScreen extends StatelessWidget {
  const TripDetailScreen({super.key, required this.tripId});

  final String tripId;

  static const _sections = [
    _TripDetailSection(title: '일정', description: '날짜별 여행 일정을 표시할 예정입니다.'),
    _TripDetailSection(title: '준비물', description: '개인/공동 준비물 목록을 표시할 예정입니다.'),
    _TripDetailSection(title: '지출', description: '공동 지출과 정산 정보를 표시할 예정입니다.'),
    _TripDetailSection(title: '기록', description: '여행 메모와 사진 기록을 표시할 예정입니다.'),
    _TripDetailSection(title: '리포트', description: 'Markdown 여행 리포트를 생성할 예정입니다.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('여행 상세')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'tripId: $tripId',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          for (final section in _sections)
            Card(
              child: ListTile(
                title: Text(section.title),
                subtitle: Text(section.description),
              ),
            ),
        ],
      ),
    );
  }
}

class _TripDetailSection {
  const _TripDetailSection({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;
}
