import 'dart:convert';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import '../model/news.dart';

// pham trong dat

class NewsService {
  static const String _base = "https://newsapi.org/v2";
  final String apiKey;

  NewsService({required this.apiKey});

  Future<List<Article>> fetchTop() async {
    final url = Uri.parse(
      "$_base/top-headlines?country=us&pageSize=30&apiKey=$apiKey",
    );
    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception("Failed: ${res.statusCode}");
    }

    final json = jsonDecode(res.body);
    if (json['status'] != 'ok') throw Exception("API Error");

    return (json['articles'] as List).map((e) => Article.fromJson(e)).toList();
  }
}
