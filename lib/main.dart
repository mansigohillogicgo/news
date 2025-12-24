import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'core/di/dependency_injection.dart';
import 'data/repositories/news_repository.dart';
import 'presentation/news/controllers/news_controller.dart';
import 'presentation/news/ view/news_home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDI(); // Initialize dependencies
  Get.put(GetIt.instance.get<NewsController>());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App',
      theme: ThemeData.light(),
      home: const NewsHomePage(),
    );
  }
}
