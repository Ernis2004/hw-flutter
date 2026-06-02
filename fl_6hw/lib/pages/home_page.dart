import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class HomePage extends StatefulWidget {
  final VoidCallback toggleTheme;

  const HomePage({
    super.key,
    required this.toggleTheme,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final pages = const [
    Center(child: Text("Чаты")),
    Center(child: Text("Звонки")),
    Center(child: Text("Контакты")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Telegram Clone"),
      ),

      drawer: AppDrawer(
        toggleTheme: widget.toggleTheme,
      ),

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "Чаты",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: "Звонки",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: "Контакты",
          ),
        ],
      ),
    );
  }
}