import 'package:flutter/material.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Контакты"),
      ),
      body: const Center(
        child: Text(
          "Список контактов",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}