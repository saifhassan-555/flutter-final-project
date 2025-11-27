import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const NavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          navItem(Icons.home_outlined, "Home", 0, context),
          navItem(Icons.search, "Explore", 1, context),

          // Center Button (Property)
          GestureDetector(
            onTap: () => onTap(2),
            child: Container(
              width: 55,
              height: 55,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.apartment, color: Colors.white, size: 28),
            ),
          ),

          navItem(Icons.message_outlined, "Messages", 3, context),
          navItem(Icons.person_outline, "Profile", 4, context),
        ],
      ),
    );
  }

  Widget navItem(IconData icon, String label, int index, BuildContext context) {
    final bool active = currentIndex == index;

    return GestureDetector(
      onTap: () {
        onTap(index); // simply switch tabs in IndexedStack
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 22, color: active ? Colors.green : Colors.grey),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: active ? Colors.green : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
