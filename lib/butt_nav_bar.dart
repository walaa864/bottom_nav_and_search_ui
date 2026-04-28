import 'package:button_navigator_bar_search/home_screen.dart';
import 'package:flutter/material.dart';
import 'walaa.dart';

class ButtnNavBar extends StatefulWidget {
  const ButtnNavBar({super.key});

  @override
  State<ButtnNavBar> createState() => _ButtonNavBarState();
}

class _ButtonNavBarState extends State<ButtnNavBar> {
  List<BottomNavigationBarItem> myList = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
    BottomNavigationBarItem(icon: Icon(Icons.category_rounded), label: ''),
  ];
  List<Widget> screens = [HomeScreen(), MyWidget()];
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return (Scaffold(
      appBar: AppBar(title: Text('buttons')),
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.black,
        items: myList,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
      ),
    ));
  }
}
