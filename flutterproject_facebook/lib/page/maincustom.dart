import 'package:flutter/material.dart';
import 'package:flutterproject_facebook/page/friends.dart';
import 'package:flutterproject_facebook/page/marketplace.dart';
import 'package:flutterproject_facebook/page/newsfeed.dart';
import 'package:flutterproject_facebook/page/notification.dart';
import 'package:flutterproject_facebook/page/profile.dart';
import 'package:flutterproject_facebook/page/reel.dart';

class MaincustomPage extends StatefulWidget {
  const MaincustomPage({super.key});

  @override
  State<MaincustomPage> createState() => _MaincustomPageState();
}

class _MaincustomPageState extends State<MaincustomPage> {
  int currentPage = 0;
  List pages = [
    const Newsfeed(),
    const ReelsPage(),
    const FriendsPage(),
    const MarketplacePage(),
    const NotificationPage(),
    const ProfilePage(),
  ];

  void onTap(int index){
    setState(() {
      currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPage,
        type: BottomNavigationBarType.fixed,
        onTap: onTap,
        items: const[
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.ondemand_video),label: "Reels"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Friends"),
          BottomNavigationBarItem(icon: Icon(Icons.local_convenience_store),label: "MarketPlace"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications),label: "Notification"),
          BottomNavigationBarItem(icon: CircleAvatar(backgroundImage: AssetImage("assets/profile/prof1.jpg"),),
          label: "Profile"),
        ],
      ),
    );
  }
}