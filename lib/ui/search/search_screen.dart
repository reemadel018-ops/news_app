import 'dart:async';

import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/api_client/dio_provider.dart'; // عدّلي الاسم
import 'package:news_app/api_client/news_api_client.dart';
import 'package:news_app/models/articles_response.dart';
import 'package:news_app/ui/home/widgets/news_card_widget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final client = NewsApiClient(provideDio());
  final controller = TextEditingController();
  Timer? timer;
  List<Article> articles = [];
  bool loading = false;
  String? error;

  void onChanged(String value) {
    timer?.cancel();
    timer = Timer(const Duration(milliseconds: 500), () => search(value.trim()));
  }

  Future<void> search(String query) async {
    setState(() {
      loading = query.isNotEmpty;
      error = null;
      articles = [];
    });
    if (query.isEmpty) return;

    try {
      final response = await client.searchArticles(query);
      if (!mounted || query != controller.text.trim()) return;
      setState(() {
        articles = response.articles ?? [];
        loading = false;
      });
    } catch (e) {
      if (!mounted || query != controller.text.trim()) return;
      setState(() {
        error = "Something went wrong";
        loading = false;
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            children: [
              TextField(
                controller: controller,
                autofocus: true,
                onChanged: onChanged,
                decoration: InputDecoration(
                  hintText: "Search",
                  prefixIcon: const Icon(IconsaxPlusLinear.search_normal),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      if (controller.text.isEmpty) {
                        Navigator.pop(context);
                      } else {
                        timer?.cancel();
                        controller.clear();
                        search("");
                      }
                    },
                  ),
                ),
              ),
              Expanded(
                child: loading
                    ? const Center(child: CircularProgressIndicator())
                    : error != null
                    ? Center(child: Text(error!))
                    : ListView.separated(
                        itemCount: articles.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 16),
                        itemBuilder: (_, i) => NewsCardWidget(article: articles[i]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}