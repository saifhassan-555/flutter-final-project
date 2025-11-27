import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      bottomNavigationBar: buildBottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// PROFILE HEADER
              Row(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage("assets/image/saif55.jpg"),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Aaron Ramsdale",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "aaronramsdale@gmail.com",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// PERSONAL INFO
              const Text(
                "Personal Info",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),

              buildMenuItem(Icons.person_outline, "Personal Data"),
              buildMenuItem(Icons.credit_card_outlined, "Payment Account"),
              buildMenuItem(Icons.lock_outline, "Account Security"),

              const SizedBox(height: 30),

              /// GENERAL
              const Text(
                "General",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),

              buildMenuItem(Icons.language, "Language"),
              buildMenuItem(Icons.notifications_none, "Push Notification"),

              buildMenuItemWithValue(
                Icons.delete_outline,
                "Clear Cache",
                "88 MB",
              ),

              const SizedBox(height: 30),

              /// ABOUT
              const Text(
                "About",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),

              buildMenuItem(Icons.help_outline, "Help Center"),
              buildMenuItem(Icons.privacy_tip_outlined, "Privacy & Policy"),
              buildMenuItem(Icons.info_outline, "About App"),
              buildMenuItem(Icons.article_outlined, "Term & Condition"),
            ],
          ),
        ),
      ),
    );
  }

  /// REUSABLE MENU ITEM

  Widget buildMenuItem(IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.black87),
          const SizedBox(width: 16),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  /// Item with right-side value (e.g. Clear Cache)
  Widget buildMenuItemWithValue(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.black87),
          const SizedBox(width: 16),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
          Text(value, style: const TextStyle(color: Colors.grey)),
          const SizedBox(width: 10),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  ///  BOTTOM NAVIGATION BAR
  Widget buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          bottomNavItem(Icons.home_outlined, "Home", false),
          bottomNavItem(Icons.search, "Explore", false),
          bottomNavItem(Icons.apartment_rounded, "Rent", true), // Active tab
          bottomNavItem(Icons.chat_bubble_outline, "Messages", false),
          bottomNavItem(Icons.person, "Profile", false),
        ],
      ),
    );
  }

  Widget bottomNavItem(IconData icon, String label, bool active) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 26, color: active ? Colors.green : Colors.grey),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: active ? Colors.green : Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
