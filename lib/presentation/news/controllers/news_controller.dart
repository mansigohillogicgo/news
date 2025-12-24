import 'package:get/get.dart';
import '../../../model/news_model.dart';
import '../../../data/repositories/news_repository.dart';

class NewsController extends GetxController {
  final NewsRepository repository;

  NewsController({required this.repository});

  RxList<NewsModel> newsList = <NewsModel>[].obs;
  RxBool isLoading = false.obs;
  RxInt page = 1.obs;
  RxString query = ''.obs;
  RxBool hasMore = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNews();
  }

  void fetchNews({bool isRefresh = false}) async {
    if (isRefresh) {
      page.value = 1;
      newsList.clear();
      hasMore.value = true;
    }
    if (!hasMore.value) return;

    try {
      isLoading.value = true;
      final fetchedNews =
      await repository.getNews(page: page.value, query: query.value.isEmpty ? null : query.value);

      if (fetchedNews.isEmpty) {
        hasMore.value = false;
      } else {
        newsList.addAll(fetchedNews);
        page.value++;
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void searchNews(String searchQuery) {
    query.value = searchQuery;
    fetchNews(isRefresh: true);
  }
}
