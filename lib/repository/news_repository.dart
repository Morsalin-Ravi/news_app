import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/categories_news_model.dart';
import 'package:news_app/models/news_channel_headlines_model.dart';





class NewsRepository {
  Future<NewsChannelHeadlinesModel> fetchNewsChannelHeadlineApi()async{
    String url = "https://newsapi.org/v2/top-headlines?country=us&apiKey=c61c7570688e401490fa9792594f314f" ;

    final response = await http.get(Uri.parse(url));

    if (kDebugMode)
    {
      print(response.body);
    }


    if(response.statusCode == 200){
      final body = jsonDecode(response.body);
      return NewsChannelHeadlinesModel.fromJson(body);

    }
    throw Exception("Error");
  }


  Future<CategoriesNewsModel> fetchCategoriesNewsApi(String category)async{
    String url = "https://newsapi.org/v2/everything?q=${category}&apiKey=c61c7570688e401490fa9792594f314f" ;

    final response = await http.get(Uri.parse(url));

    if (kDebugMode)
    {
      print(response.body);
    }


    if(response.statusCode == 200){
      final body = jsonDecode(response.body);
      return CategoriesNewsModel.fromJson(body);

    }
    throw Exception("Error");

}
}