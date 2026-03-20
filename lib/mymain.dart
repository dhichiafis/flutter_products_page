import 'package:flutter/material.dart';
import 'package:prod/data/mytheme.dart';
import 'package:prod/pages/cart.dart';
import 'package:prod/pages/home.dart';
import 'package:prod/pages/reports.dart';

class MyMainPage extends StatefulWidget {
  const MyMainPage({super.key});

  @override
  State<MyMainPage> createState() => _MyMainPageState();
}

class _MyMainPageState extends State<MyMainPage> {
  final List<Widget>pages=[
    MyHome(),
    MyCart(),
    MyReports(),

  ];
  int currentIndex=0;
  void handleTap(int index){
    setState(() {
      currentIndex=index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.secondaryBackground,
      
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: handleTap,
        currentIndex: currentIndex,
        selectedFontSize: 16,
        unselectedFontSize: 16,
        selectedLabelStyle: AppTheme.largeText,
        unselectedLabelStyle: AppTheme.smallText,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.borderColor,
      
        items: [
          BottomNavigationBarItem(
            label: 'home',
            activeIcon: Icon(Icons.home_sharp),
            icon: Icon(Icons.home)
          ),
          BottomNavigationBarItem(
            label: 'cart',
            activeIcon: Icon(Icons.add_shopping_cart_sharp),
            icon: Icon(Icons.shopping_cart)
          ),
          BottomNavigationBarItem(
            label: 'reports',
            activeIcon: Icon(Icons.bar_chart_sharp),
            icon: Icon(Icons.bar_chart)
          ),
        ],
      ),
    );
  }
}