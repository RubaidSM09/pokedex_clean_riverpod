import 'package:flutter_riverpod/legacy.dart';

enum AppFlow {
  splash,
  onboarding,
  entry,
  shell
}

final appFlowProvider = StateProvider<AppFlow>((ref) => AppFlow.splash);

final bottomNavIndexProvider = StateProvider<int>((ref) => 0);
