import 'package:flutter/material.dart';
import 'news_card.dart';

class NewsHome extends StatelessWidget {
  const NewsHome({super.key});

  final List<Map<String, String>> news = const [
    {
      'title': 'Flutter становится популярнее',
      'subtitle': 'Разработчики всё чаще выбирают Flutter.',
      'image': 'https://picsum.photos/id/1015/600/400',
    },
    {
      'title': 'Новые технологии',
      'subtitle': 'ИИ активно развивается.',
      'image': 'https://picsum.photos/id/1005/600/400',
    },
    {
      'title': 'Будущее IT',
      'subtitle': 'Мобильная разработка продолжает расти.',
      'image': 'https://picsum.photos/id/1043/600/400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Новости'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: news.length,
        itemBuilder: (context, index) {
          return NewsCard(
            title: news[index]['title']!,
            subtitle: news[index]['subtitle']!,
            image: news[index]['image']!,
          );
        },
      ),
    );
  }
}