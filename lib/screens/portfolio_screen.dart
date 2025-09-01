import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:naeel_dev/widgets/tab_content/about_tab.dart';
import 'package:naeel_dev/widgets/tab_content/certificates_tab.dart';
import 'package:naeel_dev/widgets/tab_content/contact_tab.dart';
import 'package:naeel_dev/widgets/tab_content/skill_tab.dart';
import '../widgets/profile_header.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> _tabs = [
    'About',
    'Skill',
    'Certificates',
    'Contact',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1F2937),
                  Color(0xFF111827),
                  Color(0xFF2E1065),
                ],
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
            child: Container(
              color: Colors.black.withOpacity(0.2),
            ),
          ),
          DefaultTabController(
            length: 4,
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(
                  child: ProfileHeader(
                      tabController: _tabController, tabs: _tabs),
                ),
              ],
              body: TabBarView(
                controller: _tabController,
                children: const [
                  AboutTab(),
                  SkillTab(),
                  CertificateTab(),
                  ContactTab(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
