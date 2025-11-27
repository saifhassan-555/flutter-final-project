import 'package:flutter/material.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  // Simple reusable row
  Widget buildRow(String text) {
    return Column(
      children: [
        ListTile(
          title: Text(text, style: const TextStyle(fontSize: 16)),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {},
        ),
        const Divider(height: 1),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text("About App", style: TextStyle(color: Colors.black)),
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.of(context).maybePop();
            },
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24),
          child: Column(
            children: [
              const SizedBox(height: 8),

              // Logo (placeholder)
              CircleAvatar(
                radius: 38,
                backgroundColor: Colors.transparent,
                backgroundImage: AssetImage('assets/image/plant-logo.png'),
              ),

              const SizedBox(height: 12),

              const Text('Luxeyline v1.53.0', style: TextStyle(fontSize: 14)),

              const SizedBox(height: 28),

              // Menu rows
              buildRow('Developer'),
              buildRow('Partner'),
              buildRow('Accessibility'),
              buildRow('Terms of Use'),
              buildRow('Feedback'),
              buildRow('Rate us'),
              buildRow('Visit Our Website'),
              buildRow('Follow us On Social Media'),

              const SizedBox(height: 40),
              const Text(
                'App information and links',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
