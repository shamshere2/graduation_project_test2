import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import '../../models/child_home_plan_model.dart';
import '../../models/child_model.dart';
import '../../models/child_model_extensions.dart';
import '../../models/child_progress_model.dart';
import '../../models/child_session_model.dart';
import '../navigation/children_navigation.dart';
import '../widgets/child_home_plan_tab_content.dart';
import '../widgets/child_profile_header.dart';
import '../widgets/child_profile_tab_bar.dart';
import '../widgets/child_progress_app_bar.dart';
import '../widgets/child_progress_tab_content.dart';
import '../widgets/child_sessions_tab_content.dart';
import '../widgets/children_bottom_nav_bar.dart';
import '../widgets/progress_summary_cards.dart';

class ChildProfilePage extends StatefulWidget {
  final ChildModel? child;
  final int initialTabIndex;

  const ChildProfilePage({
    super.key,
    this.child,
    this.initialTabIndex = 0,
  });

  @override
  State<ChildProfilePage> createState() => _ChildProfilePageState();
}

class _ChildProfilePageState extends State<ChildProfilePage> {
  int _selectedNavIndex = 3;
  late ChildModel _child;
  late ChildProgressModel _progress;
  late ChildHomePlanModel _homePlan;
  late ChildSessionModel _sessionModel;
  late List<SessionCard> _sessions;

  @override
  void initState() {
    super.initState();
    _child = widget.child ?? ChildModel.demo();
    _mapChildData();
    _loadChildDetails();
  }

  void _mapChildData() {
    // TODO: Replace with API response from Child Repository
    _progress = _child.toProgressModel();
    _homePlan = _child.toHomePlanModel();
    _sessionModel = _child.toSessionModel();
    _sessions = _buildTemporarySessions();
  }

  List<SessionCard> _buildTemporarySessions() {
    // TODO: Replace with API response from Child Repository (fetchChildSessions)
    return List.generate(4, SessionCard.demo);
  }

  Future<void> _loadChildDetails() async {
    // TODO: Replace with API response from Child Repository
    // final progress = await repository.fetchChildProgress(_child.id);
    // final plan = await repository.fetchChildHomePlan(_child.id);
    // final sessions = await repository.fetchChildSessions(_child.id);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: ChildProfileTabBar.tabs.length,
      initialIndex: widget.initialTabIndex.clamp(
        0,
        ChildProfileTabBar.tabs.length - 1,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: ChildProgressAppBar(
          onBackTapped: () => Navigator.pop(context),
          onNotificationTapped: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('لا توجد إشعارات جديدة')),
            );
          },
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(
                child: ChildProfileHeader(
                  child: _progress,
                  status: _child.status,
                  onViewReports: () {
                    Navigator.pushNamed(context, '/reports');
                  },
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 24),
                  child: ProgressSummaryCards(
                    progressPercentage: _progress.progressPercentage,
                    nextSession: _progress.nextSession,
                    totalSessions: _progress.totalSessions,
                  ),
                ),
              ),
              const SliverPersistentHeader(
                pinned: true,
                delegate: ChildProfileTabBarDelegate(),
              ),
            ];
          },
          body: TabBarView(
            children: [
              ChildProgressTabContent(progress: _progress),
              ChildHomePlanTabContent(plan: _homePlan),
              ChildSessionsTabContent(
                sessionModel: _sessionModel,
                sessions: _sessions,
              ),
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
      ),
    );
  }

  void _navigateToTab(int index) {
    ChildrenNavigation.handleChildrenBottomNav(
      context,
      index,
      activeIndex: 3,
      selectedChild: _child,
    );
  }
}
