import '../../model/news_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<NewsModel>> fetchNews();
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {

  @override
  Future<List<NewsModel>> fetchNews() async {
    return [];
  }
}
