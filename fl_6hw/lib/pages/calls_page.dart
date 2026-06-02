import 'package:flutter/material.dart';

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Звонки"),
      ),
      body: const Center(
        child: Text(
          "Список звонков",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}