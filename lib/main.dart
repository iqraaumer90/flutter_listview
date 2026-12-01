import 'package:flutter/material.dart';
import 'package:flutter_listview/calls_screen.dart';
import 'package:flutter_listview/chat_screen.dart';
import 'package:flutter_listview/communities.dart';
import 'package:flutter_listview/updates_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  int currentIndex = 0;
  
  final List<Widget> screens = [
    ChatScreen(),
    UpdatesScreen(),
    Communities(),
    CallsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        backgroundColor: Color(0xFF18221C),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF7CFF8A),
        unselectedItemColor: Color(0xFF9EAAA1),
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },

        items: [
          BottomNavigationBarItem(
            label:'Chats',
            icon: Icon(Icons.chat_bubble_outline_outlined),
          ),
          BottomNavigationBarItem(
            label: 'Updates',
            icon: Icon(Icons.donut_large_outlined),
          ),
          BottomNavigationBarItem(
            label: 'Communities',
            icon: Icon(Icons.groups_3_outlined),
          ),
          BottomNavigationBarItem(label: 'Calls', icon: Icon(Icons.call_sharp)),
        ],
      ),
    );
  }
}
