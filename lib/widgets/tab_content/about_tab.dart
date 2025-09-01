import 'package:flutter/material.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/app_colors.dart';

class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Intro Title
          Text(
            "About Me",
            style: AppTextStyles.profileName,
          ),
          const SizedBox(height: 20),

          // Storytelling / Bio
          const Text(
            "I’m a passionate Front-End Developer with a strong interest in crafting clean, responsive, "
            "and user-friendly digital experiences. I believe design is not only about visuals, "
            "but also about how people interact with technology. "
            "\n\nCurrently, I’m continuously learning and exploring modern frameworks "
            "to build high-quality web and mobile applications that make a real impact.",
            style: AppTextStyles.bodyText,
          ),
          const SizedBox(height: 30),

          // Experience Section
          const Text("Experience", style: AppTextStyles.profileInfo),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: AppColors.iconPrimary.withOpacity(0.8), width: 3),
              ),
            ),
            padding: const EdgeInsets.only(left: 12),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Internship — PT Shibly Teknologi Solusi",
                  style: AppTextStyles.bodyText,
                ),
                SizedBox(height: 4),
                Text(
                  "Jan 2025 – Jun 2025",
                  style: AppTextStyles.username,
                ),
                SizedBox(height: 8),
                Text(
                  "Worked as a Front-End Developer Intern. Responsible for building responsive user interfaces, connecting data through API integrations, and ensuring the application runs smoothly across various devices.",
                  style: AppTextStyles.bodyText,
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),

          // History Section
          const Text("History", style: AppTextStyles.profileInfo),
          const SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHistoryItem(
                title: "Tetum Project",
                role: "Front-End Developer",
                description:
                    "Developed and maintained responsive UI for Tetum, focusing on clean design and seamless user experience.",
              ),
              const SizedBox(height: 16),
              _buildHistoryItem(
                title: "Naomi Project",
                role: "Front-End Developer",
                description:
                    "Contributed to Naomi by implementing key features, integrating APIs, and ensuring performance across devices.",
              ),
            ],
          ),
          const SizedBox(height: 40),

          // Closing / Personal touch
          const Text(
            "Beyond coding, I enjoy exploring design trends, learning new tech stacks, and finding ways to merge creativity with functionality.",
            style: AppTextStyles.bodyText,
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem({
    required String title,
    required String role,
    required String description,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(color: AppColors.iconPrimary.withOpacity(0.8), width: 3),
        ),
      ),
      padding: const EdgeInsets.only(left: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.bodyText),
          const SizedBox(height: 4),
          Text(role, style: AppTextStyles.username),
          const SizedBox(height: 8),
          Text(description, style: AppTextStyles.bodyText),
        ],
      ),
    );
  }
}
