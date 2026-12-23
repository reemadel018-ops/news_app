
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:news_app/core/provider/app_config_provider.dart';
import 'package:provider/provider.dart';

import 'core/l10n/app_localizations.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'ui/home/home_screen.dart';
import 'ui/splash/splash_screen.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AppConfigProvider>(
      create: (context) => AppConfigProvider(),
      child: Consumer<AppConfigProvider>(
        builder: (context, provider, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          routes: {
            AppRoutes.splash: (_) => SplashScreen(),
            AppRoutes.home: (_) => HomeScreen(),
          },
          initialRoute: AppRoutes.splash,
          themeMode: provider.themeMode,
          theme: AppTheme(LightColors()).theme,
          darkTheme: AppTheme(DarkColors()).theme,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale(provider.locale),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
        ),
      ),
    );
  }
}
