import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pokedex_clean_riverpod/core/env/env_provider.dart';
import 'package:pokedex_clean_riverpod/core/env/env_reader.dart';
import 'app/app.dart';

void main() {
  final envConfig = EnvReader.config;

  runApp(ProviderScope(
    overrides: [
      envConfigProvider.overrideWithValue(envConfig),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => const AppRoot(),
    );
  }
}
