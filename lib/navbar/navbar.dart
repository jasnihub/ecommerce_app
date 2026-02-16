import 'package:ecommerceapp/cartpage.dart';
import 'package:ecommerceapp/profile.dart';
import 'package:ecommerceapp/homescreen.dart';
import 'package:ecommerceapp/viewpage.dart';
import 'package:flutter/material.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
 
 int _selectedIndex = 0; // track the selected tab

  // pages for each tab
  final List<Widget> _pages = [
    Splashscreen(),
    // Cartpage(),
    Profile(),
  ];

  // when user taps a bottom nav item
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: _pages[_selectedIndex],
bottomNavigationBar: BottomNavigationBar(
currentIndex: _selectedIndex,
onTap:_onItemTapped,
selectedItemColor: const Color.fromARGB(255, 185, 91, 122),
unselectedItemColor:Colors.blueGrey,
  items: const[
 BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
// BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
//  BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
  BottomNavigationBarItem(icon: Icon(Icons.person_2), label: "Profile"),
]
),

    );
  }
}