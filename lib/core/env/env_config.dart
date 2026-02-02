import 'package:pokedex_clean_riverpod/core/env/app_environment.dart';

class EnvConfig {
  final AppEnvironment environment;
  final String appName;
  final String apiBaseUrl;
  final bool enableLogging;

  const EnvConfig({
    required this.environment,
    required this.appName,
    required this.apiBaseUrl,
    required this.enableLogging,
  });
}