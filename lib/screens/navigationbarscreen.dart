import 'package:flutter/material.dart';
import 'package:spinecodes_store/screens/dashboard_screen.dart';
import 'package:spinecodes_store/screens/orders_screen.dart';
import 'package:spinecodes_store/screens/vegetablelist_screen.dart';

class Navigationbar extends StatefulWidget {
  Navigationbar({super.key});

  @override
  State<Navigationbar> createState() => _NavigationbarState();
}

class _NavigationbarState extends State<Navigationbar> {
  int currentIndex=0;

  final List<Widget> pages = [
    DashboardScreen(),
    VegetablesScreen(),
    OrdersScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         backgroundColor: const Color(0xFFF6F7FB),
      bottomNavigationBar: BottomNavigationBar(  unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.black,
        selectedLabelStyle: TextStyle(fontSize: 10),
        unselectedLabelStyle: TextStyle(fontSize: 10),
        
         currentIndex: currentIndex,
  onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home,), label: "Home",),
          BottomNavigationBarItem(icon: Icon(Icons.eco), label: "Vegetables"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "Orders",
          ),
        ],
      ),
      body: pages[currentIndex],
      
        );
  }
}



