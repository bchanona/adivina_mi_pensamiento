import 'package:flutter/material.dart';
import '../widgets/featured_banner.dart';
import '../widgets/profile_header.dart';
import '../widgets/stats_row.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              const ProfileHeader(),
              const SizedBox(height: 24),
              const StatsRow(),
              const SizedBox(height: 24),
              const FeaturedBanner(),
            ],
          ),
        ),
      ),
    );
  }
}
