import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class YeojeongHankanApp extends StatelessWidget {
  const YeojeongHankanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '여정한칸',
      theme: AppTheme.light(),
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
