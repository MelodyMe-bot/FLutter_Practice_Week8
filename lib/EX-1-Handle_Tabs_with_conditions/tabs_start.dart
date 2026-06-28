import 'package:flutter/material.dart';

class GreenScreen extends StatelessWidget {
  const GreenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green,
      child: Center(child: Text("Green Screen")),
    );
  }
}

class RedScreen extends StatelessWidget {
  const RedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      child: Center(child: Text("Red Screen")),
    );
  }
}

class BlueScreen extends StatelessWidget {
  const BlueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: Center(child: Text("Blue Screen")),
    );
  }
}

enum AppTabs { red, green, blue }

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  AppTabs currentTap = AppTabs.green;

  void redScreen() {
    setState(() {
      currentTap = AppTabs.red;
    });
  }

  void greenScreen() {
    setState(() {
      currentTap = AppTabs.green;
    });
  }

  void blueScreen() {
    setState(() {
      currentTap = AppTabs.blue;
    });
  }

  Widget get content {
    switch (currentTap) {
      case AppTabs.red:
        return RedScreen();
      case AppTabs.green:
        return GreenScreen();
      case AppTabs.blue:
        return BlueScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tabs navigation")),
      body: content,
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: Icon(Icons.home),
              color: Colors.red,
              onPressed: redScreen,
            ),
            SizedBox(width: 20),

            IconButton(
              onPressed: greenScreen,
              icon: Icon(Icons.home),
              color: Colors.green,
            ),

            SizedBox(width: 20),

            IconButton(
              onPressed: blueScreen,
              icon: Icon(Icons.home),
              color: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: App()));
}







