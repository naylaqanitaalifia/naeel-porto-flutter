import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactTab extends StatelessWidget {
  const ContactTab({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = 2;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildContactCard(
            color: const Color(0xFF142f61),
            icon: Icons.email,
            title: "Email",
            subtitle: "naylaqanita288@gmail.com",
            url: "mailto:naylaqanita288@gmail.com",
          ),
          _buildContactCard(
            gradient: const LinearGradient(
              colors: [
                Color(0xFFFEDA77),
                Color(0xFFF58529),
                Color(0xFFDD2A7B),
                Color(0xFF8134AF),
                Color(0xFF515BD4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            icon: FontAwesomeIcons.instagram,
            title: "Instagram",
            subtitle: "@naeelq",
            url: "https://www.instagram.com/naeelq",
          ),
          _buildContactCard(
            color: const Color(0xFF181823),
            icon: FontAwesomeIcons.github,
            title: "GitHub",
            subtitle: "@naylaqanitaalifia",
            url: "https://github.com/naylaqanitaalifia",
            showFollow: true,
          ),
          _buildContactCard(
            color: const Color(0xFF0a66c2),
            icon: FontAwesomeIcons.linkedin,
            title: "LinkedIn",
            subtitle: "@naylaqanitaalifia",
            url: "https://www.linkedin.com/in/naylaqanitaalifia/",
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard({
    Gradient? gradient,
    Color? color,
    required IconData icon,
    required String title,
    required String subtitle,
    required String url,
    bool showFollow = false,
  }) {
    return GestureDetector(
      onTap: () async {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: gradient,
          color: gradient == null ? color : null,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FaIcon(icon, color: Colors.white, size: 28),
                const Icon(Icons.open_in_new, color: Colors.white, size: 18),
              ],
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
            if (showFollow) ...[
              const SizedBox(height: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "Follow",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
