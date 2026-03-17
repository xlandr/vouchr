import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/top_nav_bar.dart';
import '../widgets/tab_bar.dart';
import '../widgets/engagement_card.dart';
import '../widgets/place_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const TopNavBar(),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const EngagementCard(
                    engagementContent: 'IMAGE/ENGAGEMENT CONTENT',
                    title: 'LOREM IPSUM LOREM',
                    companyName: 'COMPANY CODENAME',
                    category: 'Healthcare',
                    description:
                        'Brief description of company and mission in very short format, elevator pitch.',
                  ),
                  const SizedBox(height: 20),
                  const EngagementCard(
                    engagementContent: 'IMAGE/ENGAGEMENT CONTENT',
                    title: 'LOREM IPSUM LOREM',
                    companyName: 'COMPANY CODENAME',
                    category: 'Healthcare',
                    description:
                        'Brief description of company and mission in very short format, elevator pitch.',
                  ),
                  const SizedBox(height: 20),
                  const PlaceCard(
                    category: 'Public Park',
                    title: 'Shady corner at Winstead Hill',
                    description:
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sed consequat amet massa laor...',
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: VouchRTabBar(
        currentIndex: _currentTabIndex,
        onTap: (index) => setState(() => _currentTabIndex = index),
      ),
    );
  }
}
