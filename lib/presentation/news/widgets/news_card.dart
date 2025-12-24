import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../model/news_model.dart';

class NewsCard extends StatelessWidget {
  final NewsModel news;

  const NewsCard({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: news.imageUrl.isNotEmpty
            ? Image.network(news.imageUrl, width: 100, fit: BoxFit.cover)
            : null,
        title: Text(news.title),
        subtitle: Text(news.description),
        onTap: () async {
          final Uri url = Uri.parse(news.url);
          if (await canLaunchUrl(url)) {
            await launchUrl(url);
          }
        },
      ),
    );
  }
}
