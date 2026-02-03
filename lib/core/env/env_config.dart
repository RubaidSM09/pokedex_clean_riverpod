class EnvConfig {
  final String env;
  final String appName;
  final String baseUrl;
  final bool enableLogger;

  const EnvConfig({
    required this.env,
    required this.appName,
    required this.baseUrl,
    required this.enableLogger,
  });
}
