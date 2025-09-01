import 'dart:ui'; // Wajib buat blur
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_constants.dart';
import 'custom_tab_bar.dart';

class ProfileHeader extends StatelessWidget {
  final TabController tabController;
  final List<String> tabs;

  const ProfileHeader({
    super.key,
    required this.tabController,
    required this.tabs,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        // Background gradient + blur
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(AppConstants.radiusRound),
            bottomRight: Radius.circular(AppConstants.radiusRound),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              height: 480,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF1F2937), // Navy
                    Color(0xFF111827), // Ungu
                  ],
                  stops: [0.0, 1.0],
                ),
              ),
            ),
          ),
        ),

        // Profile content
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingL),
          child: Column(
            children: [
              const SizedBox(height: 70), 
              // Profile picture
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: AppConstants.cardShadow,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    'assets/images/profile.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingM),
              // Name and handle
              Text(
                'Nayla Qanita Alifia',
                style: AppTextStyles.profileName,
              ),
              const Text(
                '@naeelq',
                style: AppTextStyles.username,
              ),
              const SizedBox(height: AppConstants.paddingL),
              // Profile details
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cake_outlined, color: AppColors.iconPrimary, size: AppConstants.iconXS),
                  SizedBox(width: AppConstants.paddingXS),
                  Text('28-05-2008', style: AppTextStyles.profileInfo),
                  SizedBox(width: AppConstants.paddingM),
                  Icon(Icons.work_outline, color: AppColors.iconPrimary, size: AppConstants.iconXS),
                  SizedBox(width: AppConstants.paddingXS),
                  Text('Front-End Developer', style: AppTextStyles.profileInfo),
                ],
              ),
              const SizedBox(height: AppConstants.paddingS),
              const SizedBox(height: AppConstants.paddingM),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on_outlined, color: AppColors.iconPrimary, size: AppConstants.iconXS),
                  SizedBox(width: AppConstants.paddingXS),
                  Text('Bogor, Indonesia', style: AppTextStyles.locationInfo),
                  SizedBox(width: AppConstants.paddingM),
                ],
              ),
              const SizedBox(height: AppConstants.paddingL),
              CustomTabBar(tabController: tabController, tabs: tabs),
            ],
          ),
        ),
      ],
    );
  }
}
