import 'package:flutter/material.dart';
import '../pages/calls_page.dart';
import '../pages/contacts_page.dart';
import '../pages/settings_page.dart';

class AppDrawer extends StatelessWidget {
  final VoidCallback toggleTheme;

  const AppDrawer({
    super.key,
    required this.toggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text("Эрнис Нийматиллаев"),
            accountEmail: Text("+996 777009740"),
            currentAccountPicture: CircleAvatar(
              child: Icon(Icons.person),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.chat),
            title: const Text("Чаты"),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.call),
            title: const Text("Звонки"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CallsPage(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.people),
            title: const Text("Контакты"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ContactsPage(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Настройки"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SettingsPage(),
                ),
              );
            },
          ),

          const Divider(),

          SwitchListTile(
            title: const Text("Тёмная тема"),
            value: Theme.of(context).brightness ==
                Brightness.dark,
            onChanged: (value) {
              toggleTheme();
            },
          ),
        ],
      ),
    );
  }
}