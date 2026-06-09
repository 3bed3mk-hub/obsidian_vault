import 'package:flutter/material.dart';

void main() {
  runApp(const ObsidianVaultApp());
}

class ObsidianVaultApp extends StatelessWidget {
  const ObsidianVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Obsidian Vault',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Obsidian Vault'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              'My Notes',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: const [
                  Card(
                    child: ListTile(
                      leading: Icon(Icons.note),
                      title: Text('Shopping List'),
                      subtitle: Text('Milk, Bread, Eggs'),
                    ),
                  ),

                  Card(
                    child: ListTile(
                      leading: Icon(Icons.lock),
                      title: Text('Passwords'),
                      subtitle: Text('Encrypted note'),
                    ),
                  ),

                  Card(
                    child: ListTile(
                      leading: Icon(Icons.book),
                      title: Text('Ideas'),
                      subtitle: Text('Offline app concepts'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}