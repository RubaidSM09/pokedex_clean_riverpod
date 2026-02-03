import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex_clean_riverpod/core/env/env_provider.dart';
import 'package:pokedex_clean_riverpod/core/logger/app_logger.dart';

final loggerProvider = Provider<AppLogger>((ref) {
  final config = ref.watch(envConfigProvider);
  return AppLogger(config);
});