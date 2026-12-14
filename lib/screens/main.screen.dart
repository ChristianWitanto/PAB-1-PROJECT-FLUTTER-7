import 'package:flutter/material.dart';
import 'package:flutter_wisata_candi_34/screens/favorite.screen.dart';
import 'package:flutter_wisata_candi_34/screens/home.screen.dart';
import 'package:flutter_wisata_candi_34/screens/profile.screen.dart';
import 'package:flutter_wisata_candi_34/screens/search_screen.dart';

class MainScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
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
      //TODO 2
      body: _children[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.deepPurple[50]),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (value) {
            setState(() {
              _currentIndex = value;
            });
          },
          items: [BottomNavigationBarItem(icon: Icon(
            Icons.home,color: Colors.deepPurple,),
            label: "Home"
          ),
          BottomNavigationBarItem(icon: Icon(
            Icons.search,color: Colors.deepPurple,),
            label: "Search"
          ),
          BottomNavigationBarItem(icon: Icon(
            Icons.favorite,color: Colors.deepPurple,),
            label: "Favorite"
          ),
          BottomNavigationBarItem(icon: Icon(
            Icons.person,color: Colors.deepPurple,),
            label: "Profile"
          ),
          ],
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.deepPurple[100],
          showUnselectedLabels: true,
        ),
      ),
      //TODO 3
      //TODO 4
    );
  }
}
