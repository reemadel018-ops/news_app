import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/extensions/context_extension.dart';
import 'package:news_app/core/extensions/widget_extension.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/app_config_provider.dart';
import 'package:news_app/models/news_category.dart';
import 'package:news_app/ui/home/taps/home_tab.dart';
import 'package:news_app/ui/home/taps/news_tab.dart';
import 'package:news_app/ui/search/search_screen.dart';

import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = -1;

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      drawer: Drawer(child: drawerUI(provider)),
      appBar: AppBar(
        title: Text(
          index == -1
              ? AppLocalizations.of(context)!.home
              : provider.isEnglish
              ? categories[index].nameEn
              : categories[index].nameAr,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              );
            },
            icon: Icon(IconsaxPlusLinear.search_normal),
          ),
        ],
      ),
      body: index == -1
          ? HomeTab(onCategoryClick: changeSelectedIndex)
          : NewsTab(category: categories[index]),
    );
  }

  Widget drawerUI(AppConfigProvider provider) {
    return Column(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          color: context.colors.primary,
          child: Center(
            child: Text(
              AppLocalizations.of(context)!.appName,
              style: context.titleMedium!.copyWith(
                color: context.colors.surface,
              ),
            ),
          ),
        ),
        16.verticalSpacing,
        InkWell(
          onTap: () {
            changeSelectedIndex(-1);
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(IconsaxPlusLinear.home),
                16.horizontalSpacing,
                Text(
                  AppLocalizations.of(context)!.goToHome,
                  style: context.labelMedium,
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(IconsaxPlusLinear.color_swatch),
              8.horizontalSpacing,
              Text(
                AppLocalizations.of(context)!.theme,
                style: context.labelMedium,
              ),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 1, color: context.colors.primary),
          ),
          child: DropdownButton<ThemeMode>(
            value: provider.themeMode,
            isExpanded: true,
            underline: SizedBox(),
            padding: EdgeInsets.symmetric(horizontal: 16),
            items: [
              DropdownMenuItem<ThemeMode>(
                value: ThemeMode.dark,
                child: Text(AppLocalizations.of(context)!.dark),
              ),
              DropdownMenuItem<ThemeMode>(
                value: ThemeMode.light,
                child: Text(AppLocalizations.of(context)!.light),
              ),
            ],
            onChanged: (ThemeMode? value) {
              provider.changeTheme(value ?? ThemeMode.dark);
            },
          ),
        ),
        16.verticalSpacing,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(IconsaxPlusLinear.language_circle),
              8.horizontalSpacing,
              Text(
                AppLocalizations.of(context)!.language,
                style: context.labelMedium,
              ),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 1, color: context.colors.primary),
          ),
          child: DropdownButton<String>(
            value: provider.locale,
            isExpanded: true,
            underline: SizedBox(),
            padding: EdgeInsets.symmetric(horizontal: 16),
            items: [
              DropdownMenuItem<String>(
                value: "en",
                child: Text(AppLocalizations.of(context)!.english),
              ),
              DropdownMenuItem<String>(
                value: "ar",
                child: Text(AppLocalizations.of(context)!.arabic),
              ),
            ],
            onChanged: (String? value) {
              provider.changeLanguage(value ?? "en");
            },
          ),
        ),
      ],
    );
  }

  void changeSelectedIndex(int index) {
    setState(() {
      this.index = index;
    });
  }
}
