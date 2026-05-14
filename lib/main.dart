import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const ProviderScope(
      child: LingoFlowApp(),
    ),
  );
}

class LingoFlowApp extends ConsumerWidget {
  const LingoFlowApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Lingora',
      debugShowCheckedModeBanner: false,
      theme: LingoFlowTheme.lightTheme,
      routerConfig: router,
    );
  }
}
