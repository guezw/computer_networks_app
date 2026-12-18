import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/profile_page.dart';

class AppNavBar extends StatelessWidget {
  final int currentIndex;

  const AppNavBar({Key? key, required this.currentIndex}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Color(0xFFCCFF00),
      elevation: 8,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: Icon(Icons.home, size: 32, color: currentIndex == 0 ? Colors.black : Colors.grey),
              onPressed: () {
                if (currentIndex != 0) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const HomePage()),
                  );
                }
              },
            ),
            IconButton(
              icon: Icon(Icons.person_outline, size: 32, color: currentIndex == 1 ? Colors.black : Colors.grey),
              onPressed: () {
                if (currentIndex != 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const ProfilePage()),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}