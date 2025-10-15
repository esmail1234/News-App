import 'package:flutter/material.dart';
import 'package:news_app/custom/custom_articles.dart';
import 'package:news_app/helper/news.dart';
import 'package:news_app/model/article_model.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key, required this.category});

  final String category;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  List<ArticleModel> articles = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    getNewsData();
  }

  Future<void> getNewsData() async {
    CategoryNewsClass newsClass = CategoryNewsClass();
    await newsClass.getNews(widget.category);
    articles = newsClass.news;
    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.toUpperCase())),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : CustomArticles(articles: articles), // ✅ تمرير المقالات هنا
    );
  }
}
