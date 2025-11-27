import 'package:flutter/material.dart';

class SelectLanguages extends StatefulWidget {
  const SelectLanguages({super.key});

  @override
  State<SelectLanguages> createState() => _SelectLanguages();
}

class _SelectLanguages extends State<SelectLanguages> {
  String selectedLanguage = "English (US)";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Language",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Suggested Languages Section
            _buildLanguageSection(
              title: "Suggested Languages",
              languages: ["English (US)", "English (UK)", "Bahasa Indonesia"],
            ),

            const SizedBox(height: 20),

            /// Others Languages Section
            _buildLanguageSection(
              title: "Others Languages",
              languages: [
                "Spanish",
                "French",
                "Arabic",
                "Russian",
                "Chinese",
                "Bengali",
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSection({
    required String title,
    required List<String> languages,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Section Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 8),

          /// List of languages
          ...languages.map(
            (lang) => Column(
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      selectedLanguage = lang;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          lang,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                        if (selectedLanguage == lang)
                          const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                ),

                /// Divider except last
                if (languages.last != lang)
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    child: Divider(thickness: 0.4, color: Colors.grey.shade300),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
