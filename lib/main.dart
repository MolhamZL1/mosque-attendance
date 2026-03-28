import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/routing/routing.dart';
import 'core/services/get_it_service.dart';
import 'core/theme/App_themes.dart';
import 'features/splash/presentaion/views/splash_view.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://pvytkeqyxbcjkukwjbnp.supabase.co',
    anonKey: 'sb_publishable_yQxJ5qsdkeuCgSbmPQJqwQ__R9hUHkW',
  );
  setupSingltonGetIt();

  runApp(AttendanceApp());
}

class AttendanceApp extends StatelessWidget {
  const AttendanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      onGenerateRoute: onGenerateRoute,
      initialRoute: SplashView.routename,
      navigatorKey: navigatorKey,
    );
  }
}
