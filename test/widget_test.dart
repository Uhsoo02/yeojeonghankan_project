import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:yeojeong_hankan_app/app/app.dart';

void main() {
  testWidgets('shows nickname setup screen first', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: YeojeongHankanApp()));

    expect(find.text('여정한칸'), findsOneWidget);
    expect(find.text('친구들과 함께 여행을 계획하고 기록해보세요.'), findsOneWidget);
    expect(find.text('시작하기'), findsOneWidget);
  });

  testWidgets('moves to trip list from nickname setup', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: YeojeongHankanApp()));

    await tester.tap(find.text('시작하기'));
    await tester.pump();

    expect(find.text('내 여행방'), findsOneWidget);
    expect(find.text('아직 생성된 여행방이 없어요.'), findsOneWidget);
  });
}
