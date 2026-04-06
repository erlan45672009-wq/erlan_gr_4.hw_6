import 'package:flutter/material.dart';

void main() => runApp(const TelegramApp());

class TelegramApp extends StatefulWidget {
  const TelegramApp({super.key});

  @override
  State<TelegramApp> createState() => _TelegramAppState();
}

class _TelegramAppState extends State<TelegramApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: const Color(0xFF517DA2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF517DA2),
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFF1D2733),
        scaffoldBackgroundColor: const Color(0xFF1D2733),
      ),
      home: MainScreen(onThemeToggle: _toggleTheme, currentMode: _themeMode),
    );
  }
}

class MainScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;
  final ThemeMode currentMode;

  const MainScreen({super.key, required this.onThemeToggle, required this.currentMode});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const ChatListPage(),
      const CallListPage(),
      const ContactListPage(),
      const SettingsPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_getAppBarTitle()),
        actions: [const Icon(Icons.search), const SizedBox(width: 15)],
      ),
      drawer: AppDrawer(
        onThemeToggle: widget.onThemeToggle,
        currentMode: widget.currentMode,
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: const Color(0xFF517DA2),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: 'Чаты'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Звонки'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_page), label: 'Контакты'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Настройки'),
        ],
      ),
    );
  }

  String _getAppBarTitle() {
    switch (_selectedIndex) {
      case 0: return 'Telegram';
      case 1: return 'Звонки';
      case 2: return 'Контакты';
      case 3: return 'Настройки';
      default: return 'Telegram';
    }
  }
}

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 15,
      separatorBuilder: (context, index) => const Divider(height: 1, indent: 72),
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            radius: 26,
            backgroundColor: Colors.blueGrey.shade300,
            child: Text('К${index + 1}', style: const TextStyle(color: Colors.white)),
          ),
          title: Text('Контакт ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text('Как дела? Посмотрел проект?'),
          trailing: const Text('10:45', style: TextStyle(color: Colors.grey, fontSize: 12)),
        );
      },
    );
  }
}

class CallListPage extends StatelessWidget {
  const CallListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: Text('Абонент ${index + 1}'),
          subtitle: Row(
            children: [
              Icon(index % 3 == 0 ? Icons.call_missed : Icons.call_made, size: 16, color: index % 3 == 0 ? Colors.red : Colors.green),
              const SizedBox(width: 5),
              const Text('Сегодня, 14:20'),
            ],
          ),
          trailing: const Icon(Icons.call, color: Color(0xFF517DA2)),
        );
      },
    );
  }
}

class ContactListPage extends StatelessWidget {
  const ContactListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> names = ['Алексей', 'Бексултан', 'Владимир', 'Данияр', 'Елена', 'Замир', 'Игорь', 'Канат'];
    return ListView(
      children: [
        const ListTile(
          leading: Icon(Icons.person_add, color: Color(0xFF517DA2)),
          title: Text('Пригласить друзей', style: TextStyle(color: Color(0xFF517DA2))),
        ),
        const ListTile(
          leading: Icon(Icons.location_on_outlined, color: Color(0xFF517DA2)),
          title: Text('Найти людей рядом', style: TextStyle(color: Color(0xFF517DA2))),
        ),
        const Divider(),
        ...names.map((name) => ListTile(
          leading: CircleAvatar(child: Text(name[0])),
          title: Text(name),
          subtitle: const Text('был(а) недавно'),
        )),
      ],
    );
  }
}

class AppDrawer extends StatelessWidget {
  final VoidCallback onThemeToggle;
  final ThemeMode currentMode;

  const AppDrawer({super.key, required this.onThemeToggle, required this.currentMode});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF517DA2)),
            accountName: const Text('Эрлан А.', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            accountEmail: const Text('+996 500 41 42 34'),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Text('ЭА', style: TextStyle(fontSize: 24, color: Color(0xFF517DA2))),
            ),
          ),
          _drawerTile(Icons.group_outlined, 'Создать группу'),
          _drawerTile(Icons.person_outline, 'Контакты'),
          _drawerTile(Icons.call_outlined, 'Звонки'),
          _drawerTile(Icons.bookmark_border, 'Избранное'),
          const Divider(),
          SwitchListTile(
            secondary: Icon(currentMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode),
            title: const Text('Ночной режим'),
            value: currentMode == ThemeMode.dark,
            onChanged: (val) => onThemeToggle(),
          ),
        ],
      ),
    );
  }

  Widget _drawerTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {},
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 20),
        const CircleAvatar(radius: 40, child: Text('ЭА', style: TextStyle(fontSize: 24))),
        const ListTile(
          title: Text('Эрлан А.', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          subtitle: Text('+996 500 41 42 34', textAlign: TextAlign.center),
        ),
        const Divider(),
        _settingsItem(Icons.notifications_outlined, 'Уведомления'),
        _settingsItem(Icons.lock_outline, 'Конфиденциальность'),
        _settingsItem(Icons.pie_chart_outline, 'Данные и память'),
        _settingsItem(Icons.folder_open_outlined, 'Папки с чатами'),
        _settingsItem(Icons.language, 'Язык'),
      ],
    );
  }

  Widget _settingsItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: () {},
    );
  }
}