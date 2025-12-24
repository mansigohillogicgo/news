import '../../model/news_model.dart';
import '../datasources/news_remote_datasource.dart';
import 'news_repository.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<NewsModel>> getNews({int page = 1, String? query}) {
    return remoteDataSource.fetchNews(page: page, query: query);
  }
}
