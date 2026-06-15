import 'package:flutter/material.dart';

class TripListScreen extends StatelessWidget {
  const TripListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('내 여행방')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('아직 생성된 여행방이 없어요.'),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('여행방 만들기 기능은 준비 중입니다.')),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('여행방 만들기'),
      ),
    );
  }
}
