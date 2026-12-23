import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/extensions/context_extension.dart';
import 'package:news_app/core/extensions/widget_extension.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/app_config_provider.dart';
import 'package:news_app/models/news_category.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatelessWidget {
  final Function(int) onCategoryClick;

  const HomeTab({required this.onCategoryClick, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (_, index) => index == 0
          ? _buildGreeting(context)
          : _buildHomeCard(context, categories[index - 1], index - 1),
      separatorBuilder: (_, _) => 16.verticalSpacing,
      itemCount: categories.length + 1,
    );
  }

  Widget _buildGreeting(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Text(
      "${l10n.goodMorning}\n${l10n.newsForYou}",
      style: context.titleMedium!.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: context.colors.primary,
      ),
    );
  }

  Widget _buildHomeCard(BuildContext context, NewsCategory category, int index) {
    final provider = Provider.of<AppConfigProvider>(context);
    final isEven = index % 2 == 0;

    final arrow = Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.surface,
        shape: BoxShape.circle,
      ),
      child: Icon(
        isEven ? Icons.arrow_forward_ios_rounded : Icons.arrow_back_ios_new,
        color: context.colors.primary,
      ),
    );

  
    return Directionality(
      textDirection: TextDirection.ltr,
      child: InkWell(
        onTap: () => onCategoryClick(index),
        child: Stack(
          alignment: isEven ? .centerEnd : .centerStart,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                "assets/images/${provider.isDark ? "dark" : "light"}/${category.image}",
              ),
            ),
            Positioned(
              top: 0,
              bottom: 0,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: .spaceBetween,
                  crossAxisAlignment: isEven ? .end : .start,
                  children: [
                    Text(
                      provider.isEnglish ? category.nameEn : category.nameAr,
                      style: context.titleLarge!.copyWith(
                        color: context.colors.surface,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: context.colors.surface.withAlpha(80),
                        borderRadius: BorderRadius.circular(1000),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (!isEven) arrow,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              AppLocalizations.of(context)!.viewAll,
                              style: context.titleMedium!.copyWith(
                                color: context.colors.primary,
                              ),
                            ),
                          ),
                          if (isEven) arrow,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}