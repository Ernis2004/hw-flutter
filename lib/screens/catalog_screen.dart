import 'package:flutter/material.dart';
import '../models/item.dart';
import 'detail_screen.dart';

class CatalogScreen extends StatelessWidget {
  CatalogScreen({super.key});

  final List<Item> items = List.generate(
    10,
    (index) => Item(
      title: 'Item ${index + 1}',
      description: 'Краткое описание Item ${index + 1}',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог'),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.inventory),
              title: Text(items[index].title),
              subtitle: Text(items[index].description),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      title: items[index].title,
                      description: items[index].description,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}