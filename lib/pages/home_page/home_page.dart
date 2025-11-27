import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            label: "Messages",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// LOCATION HEADER
              const Text(
                "Your Location",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              Row(
                children: const [
                  Icon(Icons.location_on, color: Colors.green, size: 18),
                  SizedBox(width: 4),
                  Text(
                    "Chicago, New York",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              /// SEARCH BAR
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search apart, hotel, etc.",
                    icon: Icon(Icons.search),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              /// CATEGORY CHIPS
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    categoryChip("Popular", true),
                    categoryChip("Houses", false),
                    categoryChip("Apartment", false),
                    categoryChip("Villa", false),
                    categoryChip("Luxury", false),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              /// FEATURED PROPERTY
              sectionHeader("Featured Property"),
              propertyCard(
                image: "assets/image/property-1.jpg",
                title: "The Lakefront Estate",
                location: "Lake Geneva, Switzerland",
                beds: 6,
                baths: 6,
                price: "\$1,320.00",
              ),
              const SizedBox(height: 20),

              /// RECOMMENDATION
              sectionHeader("Our Recommendation"),
              propertyCard(
                image: "assets/image/property-2.jpg",
                title: "Boulevard Hotel",
                location: "Bandung, West Java",
                beds: 6,
                baths: 6,
                price: "\$1,320.00",
                rating: "4.5 (324 Reviews)",
              ),
              const SizedBox(height: 20),

              /// NEWS SECTION
              sectionHeader("Latest Property News"),
              newsCard(
                image: "assets/image/property-3.jpg",
                title:
                    "\"Incredible’ - Awe-inspiring bayside home ticks every box",
                time: "3 mins read",
              ),
              newsCard(
                image: "assets/image/property-4.jpg",
                title: "‘Old Labor Club’ warehouse to smash suburb record",
                time: "3 mins read",
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// CATEGORY CHIP
  static Widget categoryChip(String text, bool selected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.green : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  /// SECTION HEADER
  static Widget sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Featured Property",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text("See All", style: TextStyle(color: Colors.green)),
      ],
    );
  }

  /// PROPERTY CARD
  static Widget propertyCard({
    required String image,
    required String title,
    required String location,
    required int beds,
    required int baths,
    required String price,
    String? rating,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              image,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(location, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                if (rating != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(rating),
                    ],
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.bed_outlined, size: 18),
                        const SizedBox(width: 4),
                        Text("$beds Beds"),
                        const SizedBox(width: 10),
                        const Icon(Icons.bathtub_outlined, size: 18),
                        const SizedBox(width: 4),
                        Text("$baths Baths"),
                      ],
                    ),
                    Text(
                      price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// NEWS CARD
  static Widget newsCard({
    required String image,
    required String title,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              image,
              height: 90,
              width: 120,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(time, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
