import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projects/core/shared/theme.dart';
import 'package:projects/core/shared/util.dart';
import 'package:projects/features/adivina/presentation/pages/game_page.dart';
import 'package:projects/features/adivina/presentation/providers/game_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = createTextTheme(context, 'Anek Odia', 'Aboreto');
    MaterialTheme materialTheme = MaterialTheme(textTheme);
    return ChangeNotifierProvider(
      create: (_) => GameProvider(),
      child: MaterialApp(
        title: 'Adivina tu Pensamiento',
        theme: materialTheme.light(),
        darkTheme: materialTheme.dark(),
        home: const GamePage(),
      ),
    );
  }
}
