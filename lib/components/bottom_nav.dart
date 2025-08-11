import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:shopping_app/data/value_notifier.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageIndex,
      builder: (context, selectedPage, child) {
        return ValueListenableBuilder(
          valueListenable: selectedPageIndex,
          builder: (context, value, child) {
            return Container(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: GNav(
                mainAxisAlignment: MainAxisAlignment.center,
                color: Colors.grey[500],
                activeColor: Colors.black,
                tabActiveBorder: Border.all(color: Colors.white),
                tabBackgroundColor: Colors.grey.shade300,
                tabBorderRadius: 9,
                tabs: [
                  GButton(icon: Icons.home, text: 'Home'),
                  GButton(icon: Icons.shopping_basket, text: 'Cart'),
                ],
                onTabChange: (int value) {
                  selectedPageIndex.value = value;
                },
              ),
            );
          },
        );
      },
    );
  }
}
