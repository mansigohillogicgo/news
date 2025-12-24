// import 'package:get_it/get_it.dart';
// import '../../data/datasources/auth_remote_datasource.dart';
// import '../../data/datasources/news_remote_datasource.dart';
// import '../../data/repositories/news_repository_impl.dart';
// import '../../data/repositories/news_repository.dart';
// import '../../presentation/news/controllers/news_controller.dart';
//
// final sl = GetIt.instance;
//
// Future<void> setupDI() async {
//   // Controller
//   sl.registerFactory(() => NewsController(repository: sl()));
//
//   // Repository
//   sl.registerLazySingleton<NewsRepository>(
//           () => NewsRepositoryImpl(remoteDataSource: sl()));
//
//   // Data Source
//   sl.registerLazySingleton(() => AuthRemoteDataSource());
//   sl.registerLazySingleton(() => NewsRemoteDataSourceImpl(sl()));
//
// }

// import 'package:get_it/get_it.dart';
//
// import '../../data/datasources/auth_remote_datasource.dart';
// import '../../data/datasources/news_remote_datasource.dart';
// import '../../data/repositories/news_repository.dart';
// import '../../data/repositories/news_repository_impl.dart';
// import '../../presentation/news/controllers/news_controller.dart';
//
// final sl = GetIt.instance;
//
// Future<void> setupDI() async {
//
//   /// 🔐 Auth Remote DataSource (IMPLEMENTATION)
//   sl.registerLazySingleton<AuthRemoteDataSource>(
//         () => AuthRemoteDataSourceImpl(),
//   );
//
//   /// 🌐 News Remote DataSource
//   sl.registerLazySingleton<NewsRemoteDataSource>(
//         () => NewsRemoteDataSourceImpl(sl<AuthRemoteDataSource>()),
//   );
//
//   /// 📦 News Repository
//   sl.registerLazySingleton<NewsRepository>(
//         () => NewsRepositoryImpl(
//       remoteDataSource: sl<NewsRemoteDataSource>(),
//     ),
//
// );
//
//   /// 🎯 News Controller
//   sl.registerFactory(
//         () => NewsController(
//       repository: sl<NewsRepository>(),
//     ),
//   );
// }

import 'package:get_it/get_it.dart';

import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/news_remote_datasource.dart';
import '../../data/repositories/news_repository.dart';
import '../../data/repositories/news_repository_impl.dart';
import '../../presentation/news/controllers/news_controller.dart';

final sl = GetIt.instance;

Future<void> setupDI() async {
  /// 🔐 Auth Remote DataSource
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(),
  );

  /// 🌐 News Remote DataSource
  sl.registerLazySingleton<NewsRemoteDataSource>(
        () => NewsRemoteDataSourceImpl(sl<AuthRemoteDataSource>()),
  );

  /// 📦 Repository
  sl.registerLazySingleton<NewsRepository>(
        () => NewsRepositoryImpl(
      remoteDataSource: sl<NewsRemoteDataSource>(),
    ),
  );

  /// 🎯 GetX Controller
  sl.registerFactory(
        () => NewsController(
      repository: sl<NewsRepository>(),
    ),
  );
}

