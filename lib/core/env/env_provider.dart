import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex_clean_riverpod/core/env/env_config.dart';
import 'package:pokedex_clean_riverpod/core/env/env_keys.dart';

final envConfigProvider = Provider<EnvConfig>((ref) {
  return EnvConfig(
    env: dotenv.env[EnvKeys.env] ?? 'dev',
    appName: dotenv.env[EnvKeys.appName] ?? 'Pokédex',
    baseUrl: dotenv.env[EnvKeys.baseUrl] ?? '',
    enableLogger: dotenv.env[EnvKeys.enableLogger]?.toLowerCase() == 'true',
  );
});
