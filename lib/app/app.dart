import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex_clean_riverpod/features/onboarding/presentation/providers/app_flow_provider.dart';

import '../features/onboarding/presentation/pages/entry_page.dart';
import '../features/onboarding/presentation/pages/onboarding_page.dart';
import '../features/onboarding/presentation/pages/shell_page.dart';
import '../features/onboarding/presentation/pages/splash_page.dart';

class AppRoot extends ConsumerWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flow = ref.watch(appFlowProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: switch (flow) {
        AppFlow.splash => const SplashPage(),
        AppFlow.onboarding => const OnboardingPage(),
        AppFlow.entry => const EntryPage(),
        AppFlow.shell => const ShellPage(),
      },
    );
  }
}