import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello/config/router/router.dart';
import 'package:hello/config/theme/app_theme.dart';
import 'package:hello/presentation/providers/count_provider.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(modoOscuroProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: Routers.route(),
      theme: AppTheme(isDark: theme, selectColor: 0).getTheme(),
    );
  }
}