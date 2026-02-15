import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tastytrack/buttomNavigationBarScreen/Profile_screen.dart';
import 'package:tastytrack/buttomNavigationBarScreen/Favourite.dart';
import 'package:tastytrack/buttomNavigationBarScreen/cart_screen.dart';
import 'package:tastytrack/buttomNavigationBarScreen/home_scereen.dart';
import 'package:tastytrack/buttomNavigationBarScreen/search_Screen.dart';



class ButtomnavigationbarScreen extends StatefulWidget {
  ButtomnavigationbarScreen({super.key});

  @override
  State<ButtomnavigationbarScreen> createState() =>
      _ButtomnavigationbarScreenState();
}

class _ButtomnavigationbarScreenState
    extends State<ButtomnavigationbarScreen> {

  int _currentIndex = 0;

  final List<Widget> _pages =  [
    HomeScreen(),
    SearchScreen(),
    CartScreen(),
    Favourite(),
    ProfileScreen(),
  ];
  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,

      extendBody: true,
      body: _pages[_currentIndex],

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.redAccent,
        onPressed: () => _onItemTapped(2),
        child:  Icon(CupertinoIcons.cart, size: 28),
        elevation: 6,
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        color: Colors.orangeAccent,
        shape:  CircularNotchedRectangle(),
        notchMargin: 6,
        elevation: 8,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Left side
              buildNavItem(Icons.home, 0, "Home"),
              buildNavItem(Icons.search, 1, "Search"),

              // Space for FAB
               SizedBox(width: 40),
              // Right side
              buildNavItem(Icons.restaurant_menu, 3, "Menu"),
              buildNavItem(Icons.person, 4, "Profile"),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildNavItem(IconData icon, int index, String label) {
    bool isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: isActive ? 30 : 26,
            color: isActive ? Colors.redAccent : Colors.black,
          ),
           SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: isActive ? 12 : 10,
              color: isActive ? Colors.redAccent : Colors.black,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          )
        ],
      ),
    );
  }
}
