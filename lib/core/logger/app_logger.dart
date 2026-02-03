import 'package:logger/logger.dart';
import 'package:pokedex_clean_riverpod/core/env/env_config.dart';

class AppLogger {
  final Logger _logger;

  AppLogger(EnvConfig config)
  : _logger = Logger(
    level: config.enableLogger
        ? Level.debug
        : Level.nothing,
    printer: PrettyPrinter(
      methodCount: 0,
      lineLength: 90,
    ),
  );

  void d(String message) => _logger.d(message);
  void i(String message) => _logger.i(message);
  void w(String message) => _logger.w(message);
  void e(String message, [Object? error, StackTrace? stackTrace]) =>
      _logger.e(message, error: error, stackTrace: stackTrace);
}