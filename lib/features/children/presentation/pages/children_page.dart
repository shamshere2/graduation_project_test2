import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import '../../models/child_model.dart';
import '../widgets/children_app_bar.dart';
import '../widgets/section_header.dart';
import '../widgets/child_progress_card.dart';
import '../widgets/children_grid.dart';
import '../navigation/children_navigation.dart';
import '../widgets/children_bottom_nav_bar.dart';

class ChildrenPage extends StatefulWidget {
  const ChildrenPage({super.key});

  @override
  State<ChildrenPage> createState() => _ChildrenPageState();
}

class _ChildrenPageState extends State<ChildrenPage> {
  int _selectedNavIndex = 1;

  final ChildModel _mainChild = ChildModel.demo();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ChildrenAppBar(
        onNotificationTapped: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('لا توجد إشعارات جديدة')),
          );
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: 'أطفالك',
            ),
            const SizedBox(height: 16),
            ChildProgressCard(
              child: _mainChild,
              onViewDetails: () {
                ChildrenNavigation.openChildProfile(
                  context,
                  child: _mainChild,
                );
              },
            ),
            const SizedBox(height: 32),
            ChildrenGrid(
              onAddChildTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('إضافة طفل جديد')),
                );
              },
              gridItemCount: 4,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: ChildrenBottomNavBar(
        selectedIndex: _selectedNavIndex,
        onItemTapped: (index) {
          setState(() => _selectedNavIndex = index);
          _navigateToTab(index);
        },
      ),
    );
  }

  void _navigateToTab(int index) {
    ChildrenNavigation.handleChildrenBottomNav(
      context,
      index,
      activeIndex: 1,
      selectedChild: _mainChild,
    );
  }
}
