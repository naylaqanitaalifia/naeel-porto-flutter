import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class CertificateTab extends StatefulWidget {
  const CertificateTab({super.key});

  @override
  State<CertificateTab> createState() => _CertificateTabState();
}

class _CertificateTabState extends State<CertificateTab> {
  String? hoveredCertificate;

  final List<Map<String, dynamic>> certificates = [
    {
      "name": "Belajar Dasar Pemrograman Web",
      "desc": "Dicoding Indonesia",
      "date": "Oct 2023",
      "url": "https://www.dicoding.com/certificates/JMZV10RWNXN9"
    },
    {
      "name": "Belajar Membuat Fron-End Web untuk Pemula",
      // "icon": FontAwesomeIcons.laravel,
      "desc": "Dicoding Indonesia",
      "date": "Dec 2023",
      "url": "https://www.dicoding.com/certificates/0LZ0298W3X65"
    },
    {
      "name": "Belajar Dasar Visualisasi Data",
      // "icon": FontAwesomeIcons.js,
      "desc": "Dicoding Indonesia",
      "date": "Mar 2024",
      "url": "https://www.dicoding.com/certificates/GRX5Q50QVZ0M"
    },
    {
      "name": "PHP for Beginners",
      // "icon": FontAwesomeIcons.github,
      "desc": "Great Learning",
      "date": "Apr 2024",
      "url": "https://www.mygreatlearning.com/certificate/OBIVXNJG"
    },
    {
      "name": "Basic Cyber Security untuk SMA/Sederajat (Thematic Academy)",
      // "icon": FontAwesomeIcons.github,
      "desc": "Digital Talent Scholarship",
      "date": "Jun 2024",
      "url": "https://digitalent.kominfo.go.id/cek-sertifikat"
    },
    {
      "name": "Belajar Dasar AI",
      // "icon": FontAwesomeIcons.github,
      "desc": "Dicoding Indonesia",
      "date": "Sep 2024",
      "url": "https://www.dicoding.com/certificates/1OP8WQ1L8XQK"
    },
    {
      "name": "Web Development Fudamentals",
      // "icon": FontAwesomeIcons.github,
      "desc": "IBM",
      "date": "Oct 2024",
      "url": "https://www.credly.com/badges/0fd60397-10dc-48d9-b988-48aac11f1f48/linked_in_profile"
    },
    {
      "name": "Unity Essentials Pathway",
      // "icon": FontAwesomeIcons.github,
      "desc": "Unity",
      "date": "Nov 2024",
      "url": "https://www.credly.com/badges/54e0be75-b633-4f19-965c-b2e1d3bf6304/linked_in_profile"
    },
    {
      "name": "Career Guidance For Aspiring Game Developer",
      // "icon": FontAwesomeIcons.github,
      "desc": "IGDX.ID",
      "date": "Dec 2024",
      "url": "https://drive.google.com/file/d/1sU-1cjP0GIF32FG5szB1dafPbtVtt0Rj/view?usp=drive_link"
    },
    {
      "name": "Typing Certificate",
      // "icon": FontAwesomeIcons.github,
      "desc": "Ratatype",
      "date": "Mar 2025",
      "url": "https://www.ratatype.com/certificates/en/en/0/5/4/6286054.webp?0"
    },
    {
      "name": "Financial Literacy 101",
      // "icon": FontAwesomeIcons.github,
      "desc": "Dicoding Indonesia",
      "date": "May 2025",
      "url": "https://www.dicoding.com/certificates/72ZD5NW3LZYW"
    },
    {
      "name": "Belajar Dasar Pemrograman Javascript",
      // "icon": FontAwesomeIcons.github,
      "desc": "Dicoding Indonesia",
      "date": "May 2025",
      "url": "https://www.dicoding.com/certificates/53XEDR59VPRN"
    },
    {
      "name": "Talk Series #3: Beyond REST – Exploring the World of Modern API Protocols",
      // "icon": FontAwesomeIcons.github,
      "desc": "Google Developer Group On Campus Indonesia",
      "date": "Jul 2025",
      "url": "https://drive.google.com/file/d/1G8co3Q-fnR6Kh5Lr6PtqB_NPrCQV33Bs/view?usp=drive_link"
    },
    {
      "name": "Internship Certificate",
      // "icon": FontAwesomeIcons.github,
      "desc": "PT Shibly Teknologi Solusi",
      "date": "Jun 2025",
      "url": "https://drive.google.com/file/d/1yBm2bCbCWemkauIFGku7BuLEMdZig3gn/view?usp=sharing"
    },
    {
      "name": "UX Writing Introduction",
      // "icon": FontAwesomeIcons.github,
      "desc": "MySkill",
      "date": "Aug 2025",
      "url": "https://drive.google.com/file/d/1gEmdpdicn26mc2xpwzXzkLYUqE5eq2Ra/view?usp=drivesdk"
    },
    {
      "name": "Roadshow Business Simulation Club",
      // "icon": FontAwesomeIcons.github,
      "desc": "Universitas Pakuan",
      "date": "Aug 2025",
      "url": "https://drive.google.com/file/d/1Krx5Njaq-VemCb7R7Jb1FL-EohpTs-WQ/view?usp=sharing"
    },
    {
      "name": "Wordpress Introduction",
      // "icon": FontAwesomeIcons.github,
      "desc": "MySkill",
      "date": "Aug 2025",
      "url": "https://drive.google.com/file/d/1hgxnhQpUJYlIQKHfg6pnLmG7u1uUDNOh/view?usp=drivesdk"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width > 1200
        ? 4
        : width > 900
            ? 3
            : width > 600
                ? 2
                : 1;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Certificates",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: certificates
                .map((cert) => SizedBox(
                      width: (width - (crossAxisCount - 1) * 20) /
                          crossAxisCount,
                      child: _buildCertificateCard(cert),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCertificateCard(Map<String, dynamic> cert) {
    final bool isHovered = hoveredCertificate == cert["name"];

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hoveredCertificate = cert["name"]),
      onExit: (_) => setState(() => hoveredCertificate = null),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () async {
            final url = cert["url"];
            if (url != null && await canLaunchUrl(Uri.parse(url))) {
              await launchUrl(Uri.parse(url),
                  mode: LaunchMode.externalApplication);
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 180,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: isHovered
                  ? const LinearGradient(
                      colors: [Color(0xFF2563EB), Color(0xFF1E40AF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : const LinearGradient(
                      colors: [Color(0xFF1F2937), Color(0xFF111827)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: isHovered
                      ? Colors.blueAccent.withOpacity(0.6)
                      : Colors.black.withOpacity(0.4),
                  blurRadius: isHovered ? 20 : 8,
                  offset: const Offset(0, 6),
                ),
              ],
              border: Border.all(
                color: Colors.white24,
                width: 1.5,
              ),
            ),
            child: AnimatedScale(
              scale: isHovered ? 1.05 : 1.0,
              duration: const Duration(milliseconds: 250),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // FaIcon(
                          //   cert["icon"],
                          //   color: Colors.white,
                          //   size: 28,
                          // ),
                          // const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              cert["name"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        cert["desc"],
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          cert["date"],
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 12,
                          ),
                        ),
                      )
                    ],
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: FaIcon(
                      FontAwesomeIcons.link,
                      color: isHovered ? Colors.white : Colors.white70,
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
