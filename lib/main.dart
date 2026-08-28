import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة تنسيق التواريخ للغتين العربية والإنجليزيّة
  await initializeDateFormatting('en', null);
  await initializeDateFormatting('ar', null);

  runApp(
    const ProviderScope(
      child: ZenBudgetApp(),
    ),
  );
}

class ZenBudgetApp extends ConsumerWidget {
  const ZenBudgetApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'ZenBudget',
      debugShowCheckedModeBanner: false,

      // اللغات المدعومة
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],

      // إضافة محولات الترجمة لتطبيق عناصر Material/Cupertino للغة العربية تلقائياً
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // اختيار اللغة المناسبة بناءً على لغة جهاز المستخدم
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        if (deviceLocale != null) {
          for (var locale in supportedLocales) {
            if (locale.languageCode == deviceLocale.languageCode) {
              return locale;
            }
          }
        }
        return const Locale('en');
      },

      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}