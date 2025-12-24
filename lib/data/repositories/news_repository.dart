import '../../model/news_model.dart';

abstract class NewsRepository {
  Future<List<NewsModel>> getNews({int page = 1, String? query});
}
