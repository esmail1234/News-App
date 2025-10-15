import 'package:dio/dio.dart';
import 'package:news_app/model/article_model.dart';

class News {
  List<ArticleModel> news = [];

  Future<void> getNews() async {
    String url =
        "https://newsapi.org/v2/top-headlines?country=us&apiKey=5742a9ede2234b65a8ec57c3efe17489";

    try {
      var response = await Dio().get(url);

      if (response.statusCode == 200) {
        var data = response.data['articles'];

        for (var element in data) {
          if (element['urlToImage'] != null && element['description'] != null) {
            ArticleModel articleModel = ArticleModel(
              title: element['title'],
              description: element['description'],
              url: element['url'],
              urlToImage: element['urlToImage'],
            );

            news.add(articleModel);
          }
        }
      } else {
       print("Error: ${response.statusCode}");
      }
    } catch (e) {
       print("Exception: $e");
    }
  }
}


class CategoryNewsClass {
  List<ArticleModel> news = [];

  Future<void> getNews(String category) async {
    String url =
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=5742a9ede2234b65a8ec57c3efe17489";

    try {
      var response = await Dio().get(url);

      if (response.statusCode == 200) {
        var data = response.data['articles'];

        for (var element in data) {
          if (element['urlToImage'] != null && element['description'] != null) {
            ArticleModel articleModel = ArticleModel(
              title: element['title'],
              description: element['description'],
              url: element['url'],
              urlToImage: element['urlToImage'],
            );

            news.add(articleModel);
          }
        }
      } else {
       print("Error: ${response.statusCode}");
      }
    } catch (e) {
       print("Exception: $e");
    }
  }
}