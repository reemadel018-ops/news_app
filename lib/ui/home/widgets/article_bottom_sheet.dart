import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/extensions/context_extension.dart';
import 'package:news_app/models/articles_response.dart';
import 'package:news_app/ui/articles/article_screen.dart';


void showArticleSheet(BuildContext context, Article article) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: context.colors.primary,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: article.urlToImage ?? "",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => const SizedBox(),
              ),
            ),
            Text(
              article.content ?? article.description ?? "",
              maxLines: 6,
              overflow: TextOverflow.ellipsis,
              style: context.bodyMedium!.copyWith(color: context.colors.onPrimary),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: context.colors.onPrimary,
                foregroundColor: context.colors.primary,
              ),
              onPressed: article.url == null
                  ? null
                  : () {
                      Navigator.pop(sheetContext);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ArticleScreen(url: article.url!),
                        ),
                      );
                    },
              child: const Text("View Full Article"),
            ),
          ],
        ),
      ),
    ),
  );
}