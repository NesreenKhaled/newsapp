
import 'package:flutter/material.dart';
import 'package:newsapp/widgets/news_list_view.dart';
import 'package:newsapp/services/news_services.dart';
import 'package:dio/dio.dart';
import 'package:newsapp/models/article_model.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';


class NewsListViewBuilder extends StatefulWidget {
  
const NewsListViewBuilder({super.key,required this.category});
final String category;
  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}

class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
  var future;

  @override
  void initState() {
    super.initState();
    future = NewsServices(Dio()).getNews(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return NewsListView(articles: snapshot.data!);
        } else if (snapshot.hasError) {
          return const SliverFillRemaining(
            child: Center(
              child: Text(
                'Oops, something went wrong, please try again later',
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
          );
        } else {
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: SpinKitFadingCircle(color: Colors.orange, size: 60.0),
            ),
          );
        }
      },
    );
  }
}
