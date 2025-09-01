import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SkillTab extends StatefulWidget {
  const SkillTab({super.key});

  @override
  State<SkillTab> createState() => _SkillTabState();
}

class _SkillTabState extends State<SkillTab> {
  String? hoveredSkill;

  final List<Map<String, dynamic>> frameworks = [
    {"name": "React", "icon": FontAwesomeIcons.react, "desc": "JavaScript library for building user interfaces"},
    {"name": "Next.js", "icon": FontAwesomeIcons.n, "desc": "React framework for production-grade web apps"},
    {"name": "JavaScript", "icon": FontAwesomeIcons.js, "desc": "Programming language of the web"},
    {"name": "Flutter", "icon": FontAwesomeIcons.mobile, "desc": "Cross-platform UI toolkit by Google"},
    {"name": "PHP", "icon": FontAwesomeIcons.php, "desc": "Backend scripting language"},
    {"name": "Laravel", "icon": FontAwesomeIcons.laravel, "desc": "PHP web framework for rapid development"},
  ];

  final List<Map<String, dynamic>> others = [
    {"name": "Notion", "icon": FontAwesomeIcons.trello, "desc": "Project management and collaboration tool"},
    {"name": "Github", "icon": FontAwesomeIcons.github, "desc": "Code hosting and version control"},
    {"name": "ClickUp", "asset": "assets/images/clickup-logo.png", "desc": "Project management platform"},
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final padding = 24.0;
    final spacing = 20.0;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Frameworks & Libraries",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          _buildSkillGrid(frameworks, width, padding, spacing),

          const SizedBox(height: 40),
          const Text(
            "Others",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          _buildSkillGrid(others, width, padding, spacing),
        ],
      ),
    );
  }

  Widget _buildSkillGrid(List<Map<String, dynamic>> skills, double screenWidth, double padding, double spacing) {
    // hitung berapa banyak card yang muat per row
    final maxCardWidth = 120.0;
    int count = (screenWidth - padding * 2 + spacing) ~/ (maxCardWidth + spacing);
    count = count < 1 ? 1 : count;
    final cardWidth = (screenWidth - padding * 2 - spacing * (count - 1)) / count;

    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: skills.map((skill) => _buildSkillCard(skill, cardWidth)).toList(),
    );
  }

  Widget _buildSkillCard(Map<String, dynamic> skill, double size) {
    final bool isHovered = hoveredSkill == skill["name"];

    return MouseRegion(
      onEnter: (_) => setState(() => hoveredSkill = skill["name"]),
      onExit: (_) => setState(() => hoveredSkill = null),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: size,
            height: size,
            decoration: BoxDecoration(
              gradient: isHovered
                  ? const LinearGradient(
                      colors: [Color(0xFF2563EB), Color(0xFF1E40AF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: isHovered ? null : const Color(0xFF1F2937),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white24,
                width: 1.5,
              ),
              boxShadow: isHovered
                  ? [
                      BoxShadow(
                        color: Colors.blueAccent.withOpacity(0.6),
                        blurRadius: 20,
                        spreadRadius: 2,
                        offset: const Offset(0, 6),
                      )
                    ]
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )
                    ],
            ),
            child: Center(
              child: AnimatedScale(
                scale: isHovered ? 1.2 : 1.0,
                duration: const Duration(milliseconds: 250),
                child: skill.containsKey("icon")
                    ? FaIcon(
                        skill["icon"],
                        color: Colors.white,
                        size: size / 3,
                      )
                    : Image.asset(
                        skill["asset"],
                        width: size / 3,
                        height: size / 3,
                      ),
              ),
            ),
          ),

          if (isHovered)
            Positioned(
              bottom: size + 10,
              child: AnimatedOpacity(
                opacity: isHovered ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 8,
                      )
                    ],
                  ),
                  child: Text(
                    skill["desc"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
