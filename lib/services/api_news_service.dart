import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class ApiNewsService {
  final String _apiKey = 'f9a424cb645c4053ba29196edc298035';

  Future<List<NewsModel>> fetchNews() async {
    final url = 'https://newsapi.org/v2/top-headlines?country=id&apiKey=$_apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List articles = data['articles'];
      return articles.map((e) => NewsModel.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat berita: ${response.statusCode}');
    }
  }
}
