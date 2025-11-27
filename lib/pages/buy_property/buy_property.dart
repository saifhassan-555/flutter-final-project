import 'package:flutter/material.dart';

class BuyProperty extends StatelessWidget {
  const BuyProperty({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ///  PROPERTY IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/image/property-1.jpg',
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),

              /// TITLE + RATING
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Apartment",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.orange, size: 18),
                      SizedBox(width: 4),
                      Text(
                        "4.9 (232 reviews)",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              const Text(
                "Tony Stark’s Dream Mansion",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),

              const Text(
                "1935 Roney St, New York",
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),

              const SizedBox(height: 16),

              ///  BED / BATH / AREA
              propertyStats(),
              const SizedBox(height: 20),

              ///  LISTING AGENT
              const Text(
                "Listing Agent",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundImage: AssetImage('assets/image/saif55.jpg'),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "Saif Hassan\nRealtor",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.call, color: Colors.green),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.message, color: Colors.green),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// OVERVIEW
              const Text(
                "Overview",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                "Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),

              /// GALLERY
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Gallery",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    galleryItem('assets/image/property-2.jpg'),
                    galleryItem('assets/image/property-3.jpg'),
                    galleryItem('assets/image/property-4.jpg'),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              ///  MAP
              const Text(
                "Location on Maps",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/image/map.jpg',
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 24),

              ///FEATURES
              const Text(
                "Features & Amenities",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),

              buildInfoRow("Status", "For Sale"),
              buildInfoRow("Living Area", "1,253 sqft"),
              buildInfoRow("Type", "Condo"),
              buildInfoRow("Year Built", "2020"),
              buildInfoRow("Bedrooms", "4"),

              const SizedBox(height: 30),

              ///PRICE + BUTTON
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "\$455,999",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 45,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          child: Text(
                            "Buy Now",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  /// REUSABLE WIDGETS

  Widget propertyStats() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: const [
            Icon(Icons.bed_outlined, size: 20, color: Colors.grey),
            SizedBox(width: 6),
            Text("3 Beds", style: TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ),
        Row(
          children: const [
            Icon(Icons.bathtub_outlined, size: 20, color: Colors.grey),
            SizedBox(width: 6),
            Text("1 Bath", style: TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ),
        Row(
          children: const [
            Icon(Icons.straighten, size: 20, color: Colors.grey),
            SizedBox(width: 6),
            Text(
              "1,945 sqft",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, color: Colors.grey)),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  static Widget galleryItem(String img) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      width: 90,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
      ),
    );
  }
}
