import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_neumorphic/flutter_neumorphic.dart';
import 'package:stacked_services/stacked_services.dart';
import 'app/configs.dart';
import 'app/locator.dart';
import 'app/theme.dart';
import 'ui/views/main/main_view.dart';

Future main() async {
  await setupLocator();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: NeumorphicApp(
        navigatorKey: StackedService.navigatorKey,
        title: PersonalDetails.userName,
        debugShowCheckedModeBanner: false,
        home: const MainView(),
        themeMode: ((defaultTargetPlatform == TargetPlatform.iOS) ||
                (defaultTargetPlatform == TargetPlatform.android))
            ? ThemeMode.dark
            : ThemeMode.light,
        theme: neumorphicLightTheme,
        darkTheme: neumorphicDarkTheme,
      ),
    );
  }
}
