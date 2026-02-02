import 'package:pokedex_clean_riverpod/core/env/app_environment.dart';
import 'package:pokedex_clean_riverpod/core/env/env_config.dart';

class EnvReader {
  static const _env = String.fromEnvironment('ENV', defaultValue: 'dev');

  static EnvConfig get config {
    switch (_env) {
      case 'prod':
        return const EnvConfig(
          environment: AppEnvironment.prod,
          appName: 'Pokédex',
          apiBaseUrl: 'https://api.pokemon.com',
          enableLogging: false,
        );
      case 'dev':
        default:
          return const EnvConfig(
            environment: AppEnvironment.dev,
            appName: 'Pokédex Dev',
            apiBaseUrl: 'https://dev.api.pokemon.com',
            enableLogging: true,
          );
    }
  }
}