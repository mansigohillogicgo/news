// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../../model/news_model.dart';
// import '../../core/utils/app_constants.dart';
// import 'auth_remote_datasource.dart';
//
// abstract class NewsRemoteDataSource {
//   Future<List<NewsModel>> fetchNews({int page = 1, String? query});
// }
// class NewsRemoteDataSourceImpl {
//   final AuthRemoteDataSource auth;
//
//   NewsRemoteDataSourceImpl(this.auth);
//
//   Future<List<NewsModel>> fetchNews() async {
//     final token = await auth.login();
//
//     final response = await http.get(
//       Uri.parse("${AppConstants.baseUrl}news"),
//       headers: {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       },
//     );
//
//     final data = jsonDecode(response.body);
//     final List list = data['data'];
//     return list.map((e) => NewsModel.fromJson(e)).toList();
//   }
// }
//

//
//
// // class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
// //   @override
// //   Future<List<NewsModel>> fetchNews({int page = 1, String? query}) async {
// //     final uri = Uri.parse(AppConstants.baseUrl).replace(
// //       queryParameters: {
// //         'page': page.toString(),
// //         if (query != null) 'q': query,
// //         'apiKey': AppConstants.apiKey,
// //       },
// //     );
// //
// //     final response = await http.get(uri);
// //
// //     if (response.statusCode == 200) {
// //       final data = jsonDecode(response.body);
// //       final List articles = data['articles'];
// //       return articles.map((e) => NewsModel.fromJson(e)).toList();
// //     } else {
// //       throw Exception('Failed to load news');
// //     }
// //   }
// // }

import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../model/news_model.dart';
import 'auth_remote_datasource.dart';

abstract class NewsRemoteDataSource {
  Future<List<NewsModel>> fetchNews({int page = 1, String? query});
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final AuthRemoteDataSource auth;

  NewsRemoteDataSourceImpl(this.auth);

  static const String _baseUrl = 'https://stageapp.gohealthcompass.com/api/v1';

  @override
  Future<List<NewsModel>> fetchNews({int page = 1, String? query}) async {
    final token = await auth.login();

    final uri = Uri.parse('$_baseUrl/news').replace(queryParameters: {
      'page': page.toString(),
      if (query != null && query.isNotEmpty) 'search': query,
    });

    final response = await http.get(
      uri,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );





    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List list = decoded['data'];
      return list.map((e) => NewsModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load news: ${response.statusCode}');
    }
  }
}
