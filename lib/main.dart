import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'services/storage_service.dart';
import 'services/notification_service.dart';
import 'screens/home_screen.dart';
import 'screens/analytics_screen.dart';
import 'theme/app_theme.dart';

final storageService = StorageService();
final notificationService = NotificationService();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  await storageService.init();
  await notificationService.init();

  runApp(const DailyPlannerApp());
}

class DailyPlannerApp extends StatelessWidget {
  const DailyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Planner',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  late final List<Widget> _screens = [
    const HomeScreen(),
    AnalyticsScreen(storage: storageService),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppTheme.divider, width: 1)),
        ),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          backgroundColor: AppTheme.surface,
          indicatorColor: AppTheme.accent.withValues(alpha: 0.12),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: [
            NavigationDestination(
              icon: RepaintBoundary(
                  child: HugeIcon(
                icon: HugeIcons.strokeRoundedHome09,
                size: 22,
                color: AppTheme.textSecondary,
              )),
              selectedIcon: RepaintBoundary(
                  child: HugeIcon(
                icon: HugeIcons.strokeRoundedHome09,
                size: 22,
                color: AppTheme.accent,
              )),
              label: 'Home',
            ),
            NavigationDestination(
              icon: RepaintBoundary(
                  child: HugeIcon(
                icon: HugeIcons.strokeRoundedAnalytics01,
                size: 22,
                color: AppTheme.textSecondary,
              )),
              selectedIcon: RepaintBoundary(
                  child: HugeIcon(
                icon: HugeIcons.strokeRoundedAnalytics01,
                size: 22,
                color: AppTheme.accent,
              )),
              label: 'Overview',
            ),
          ],
        ),
      ),
    );
  }
}
