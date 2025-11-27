import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  bool notifications = true;
  bool sound = false;
  bool vibrate = false;
  bool offers = false;
  bool payments = false;
  bool cashback = false;
  bool updates = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.only(left: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        centerTitle: true,
        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              Text(
                "Push Notifications",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 12),

              /// Switch Rows
              _buildSwitchTile("Notifications", notifications, (v) {
                setState(() => notifications = v);
              }),

              _divider(),

              _buildSwitchTile("Sound", sound, (v) {
                setState(() => sound = v);
              }),

              _divider(),

              _buildSwitchTile("Vibrate", vibrate, (v) {
                setState(() => vibrate = v);
              }),

              _divider(),

              _buildSwitchTile("Special Offers", offers, (v) {
                setState(() => offers = v);
              }),

              _divider(),

              _buildSwitchTile("Payments", payments, (v) {
                setState(() => payments = v);
              }),

              _divider(),

              _buildSwitchTile("Cashback", cashback, (v) {
                setState(() => cashback = v);
              }),

              _divider(),

              _buildSwitchTile("App Updates", updates, (v) {
                setState(() => updates = v);
              }),
            ],
          ),
        ),
      ),
    );
  }

  /// Switch Row Widget
  Widget _buildSwitchTile(String title, bool value, Function(bool) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        Switch(value: value, onChanged: onChanged, activeColor: Colors.green),
      ],
    );
  }

  /// Divider
  Widget _divider() {
    return Divider(color: Colors.grey.shade300, height: 26, thickness: 1);
  }
}
