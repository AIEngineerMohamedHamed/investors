import 'package:flutter/foundation.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:invistor_side_asser/features/auth/login_page.dart';
import 'package:invistor_side_asser/features/main_page/main_page.dart';
import 'package:invistor_side_asser/features/users/presentation/pages/user_pages.dart';

import 'features/provider/pages/provider_page.dart';
import 'features/reports/presentation/pages/reports_page.dart';

void main() {
  runApp(
    DevicePreview(enabled: !kReleaseMode, builder: (context) => const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),

      home: LoginScreen(),
    );
  }
}
