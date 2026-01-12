import 'package:dio/dio.dart';

import 'package:newsapp/models/article_model.dart';

class NewsServices {
  final Dio dio;
  NewsServices(this.dio);
  Future<List<ArticleModel>> getNews({ required String category}) async {
    try {
      Response response = await dio.get(
        'https://gnews.io/api/v4/top-headlines?category=$category&apikey=73832639d8888d2a0e41114228da5d28&lang=ar&country=eg',
      );
      Map<String, dynamic> jsonData = response.data;
      print(jsonData['articles']);
      List<ArticleModel> articleList = [];
      for (var article in jsonData['articles']) {
        ArticleModel articleModel = ArticleModel(
          title: article['title'],
          subtitle: article['description'],
          image: article['image'],
        );
        articleList.add(articleModel);
      }
      return articleList;
    } catch (e) {
      return throw Exception();
    }
  }
}
