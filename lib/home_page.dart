import 'package:flutter/material.dart';
import 'package:glassy_bottom_bar/new_bottom_nav.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Dummy data list for the scrollable ListView
  final List<Map<String, String>> items = List.generate(
    30,
    (i) => {
      'title': 'Item ${i + 1}',
      'subtitle': 'This is the description for item ${i + 1}',
    },
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 6.0,
                ),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(item['title']!),
                  subtitle: Text(item['subtitle']!),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Placeholder tap action
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Tapped ${item['title']}')),
                    );
                  },
                ),
              );
            },
          ),
          Padding(padding: const EdgeInsets.all(16.0), child: NewBottomNav()),
        ],
      ),
      //bottomNavigationBar: NewBottomNav(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      //floatingActionButton: BottomNavBar(),
    );
  }
}
