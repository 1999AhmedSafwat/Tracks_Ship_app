import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'login/login.dart';
import 'package:adaptive_theme/adaptive_theme.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
      EasyLocalization(
          supportedLocales: [Locale('en',), Locale('ar')],
          path: 'assets/translations',
          fallbackLocale: Locale('en', ),saveLocale: true,
          child: MyApp()
      ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  Widget build(BuildContext context) {

    return AdaptiveTheme(
      light: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff2490A9),
          brightness: Brightness.light,
        ),
      ),

      dark: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff2490A9),
          brightness: Brightness.dark,
        ),
      ),

      initial: AdaptiveThemeMode.light,

      builder: (theme, darkTheme) => MaterialApp(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        debugShowCheckedModeBanner: false,
        theme: theme,
        darkTheme: darkTheme,
        home: LoginView(),
      ),
    );

  }
}
