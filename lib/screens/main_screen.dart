import 'package:flutter/material.dart';
import 'package:flutter_pab1/screens/favorite_screen.dart';
import 'package:flutter_pab1/screens/home_screen.dart';
import 'package:flutter_pab1/screens/profile_screen.dart';
import 'package:flutter_pab1/screens/search_screen.dart';

class MainScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScreen> createState() => _MainScreen();
}

class _MainScreen extends State<MainScreen> {
  //TODO 1
  int _currentIndex = 0;
  final List<Widget> _children = [
    HomeScreen(),
    SearchScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //TODO 2 Property Body
      body: _children[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.deepPurple[50]),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (value){
            setState(() {
              _currentIndex = value;  
            });
          },

          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.deepPurple),
              label: "Home"
            ),

             BottomNavigationBarItem(
              icon: Icon(Icons.search, color: Colors.deepPurple),
              label: "Search"
            ),

             BottomNavigationBarItem(
              icon: Icon(Icons.favorite, color: Colors.deepPurple),
              label: "Favorite"
            ),

             BottomNavigationBarItem(
              icon: Icon(Icons.person, color: Colors.deepPurple),
              label: "Profile"
            ),
          ],
          selectedItemColor: Colors.deepPurple[90],
          unselectedItemColor: Colors.deepPurple[75],
          showSelectedLabels: true,
        ),
        
        //TODO 3
        //TODO 4
      ),
    );
  }
}
