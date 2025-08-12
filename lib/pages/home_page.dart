import 'package:flutter/material.dart';
import 'package:shopping_app/components/bottom_nav.dart';
import 'package:shopping_app/data/value_notifier.dart';
import 'package:shopping_app/pages/cart_page.dart';
import 'package:shopping_app/pages/ghar_page.dart';
import 'package:shopping_app/pages/start_page.dart';

List<Widget> pages = [GharPage(), CartPage()];
final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isSwitched,
      builder: (context, DarkModeOn, child) {
        return Scaffold(
          key: _scaffoldKey,
          endDrawer: Drawer(
            backgroundColor: Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    DrawerHeader(
                      child: Image.asset('assets/images/addidas logo.png'),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 25),
                      child: Divider(color: Colors.grey[800]),
                    ),
                    ListTile(
                      leading: Icon(Icons.home, color: Colors.black),
                      title: Text(
                        'Home',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    ListTile(
                      onTap: () {},
                      leading: Icon(Icons.info, color: Colors.black),
                      title: Text(
                        'About',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    SwitchListTile(
                      title: Text('Dark Mode'),
                      value: DarkModeOn,
                      onChanged: (bool value) {
                        isSwitched.value = value;
                      },
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return StartPage();
                          },
                        ),
                      );
                    },
                    leading: Icon(Icons.logout, color: Colors.black),
                    title: Text(
                      'Logout',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ),
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  _scaffoldKey.currentState?.openEndDrawer();
                },
                icon: Icon(Icons.menu, color: Colors.black),
              ),
            ],
          ),
          body: ValueListenableBuilder(
            valueListenable: selectedPageIndex,
            builder: (context, selectedPage, child) {
              return pages.elementAt(selectedPage);
            },
          ),
          bottomNavigationBar: BottomNavBar(),
        );
      },
    );
  }
}
