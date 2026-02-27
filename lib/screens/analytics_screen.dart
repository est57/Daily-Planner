import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';

class AnalyticsScreen extends StatelessWidget {
  final StorageService storage;
  const AnalyticsScreen({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: storage.listenable,
          builder: (context, box, _) {
            final weekly = storage.getWeeklyCompletionData();
            final categories = storage.getCategoryBreakdown();
            final total = storage.getAllTasks().length;
            final completed =
                storage.getAllTasks().where((t) => t.isCompleted).length;

            final days = weekly.keys.toList();
            final maxY =
                weekly.values.fold(0, (a, b) => a > b ? a : b).toDouble();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Pinned header
                Container(
                  color: AppTheme.bg,
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Overview',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                          letterSpacing: -0.8,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Your productivity at a glance',
                        style: TextStyle(
                            fontSize: 13, color: AppTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
                // Scrollable body
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _summaryCard('Total Tasks', total.toString(),
                                HugeIcons.strokeRoundedTask01, AppTheme.accent),
                            const SizedBox(width: 12),
                            _summaryCard(
                                'Completed',
                                completed.toString(),
                                HugeIcons.strokeRoundedCheckmarkCircle02,
                                AppTheme.success),
                            const SizedBox(width: 12),
                            _summaryCard(
                              'Pending',
                              (total - completed).toString(),
                              HugeIcons.strokeRoundedClock01,
                              AppTheme.warning,
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),

                        // Weekly bar chart
                        _sectionTitle('Tasks Completed This Week'),
                        const SizedBox(height: 16),
                        Container(
                          height: 200,
                          padding: const EdgeInsets.fromLTRB(8, 12, 12, 8),
                          decoration: BoxDecoration(
                            color: AppTheme.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppTheme.divider),
                          ),
                          child: weekly.isEmpty
                              ? const Center(
                                  child: Text('No data yet',
                                      style: TextStyle(
                                          color: AppTheme.textSecondary)))
                              : BarChart(
                                  BarChartData(
                                    maxY: (maxY + 1).clamp(3, double.infinity),
                                    gridData: FlGridData(
                                      show: true,
                                      drawVerticalLine: false,
                                      getDrawingHorizontalLine: (v) =>
                                          const FlLine(
                                        color: AppTheme.divider,
                                        strokeWidth: 1,
                                      ),
                                    ),
                                    borderData: FlBorderData(show: false),
                                    titlesData: FlTitlesData(
                                      leftTitles: const AxisTitles(
                                          sideTitles: SideTitles(
                                              showTitles: true,
                                              reservedSize: 28,
                                              interval: 1)),
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          getTitlesWidget: (val, meta) {
                                            final idx = val.toInt();
                                            if (idx < 0 || idx >= days.length) {
                                              return const SizedBox();
                                            }
                                            return Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 6),
                                              child: Text(
                                                days[idx],
                                                style: const TextStyle(
                                                    fontSize: 10,
                                                    color:
                                                        AppTheme.textSecondary),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      topTitles: const AxisTitles(
                                          sideTitles:
                                              SideTitles(showTitles: false)),
                                      rightTitles: const AxisTitles(
                                          sideTitles:
                                              SideTitles(showTitles: false)),
                                    ),
                                    barGroups: List.generate(days.length, (i) {
                                      final count =
                                          weekly[days[i]]?.toDouble() ?? 0;
                                      return BarChartGroupData(
                                        x: i,
                                        barRods: [
                                          BarChartRodData(
                                            toY: count,
                                            color: AppTheme.accent,
                                            width: 22,
                                            borderRadius:
                                                const BorderRadius.vertical(
                                              top: Radius.circular(6),
                                            ),
                                            backDrawRodData:
                                                BackgroundBarChartRodData(
                                              show: true,
                                              toY: (maxY + 1)
                                                  .clamp(3, double.infinity),
                                              color: AppTheme.divider
                                                  .withValues(alpha: 0.4),
                                            ),
                                          ),
                                        ],
                                      );
                                    }),
                                  ),
                                ),
                        ),
                        const SizedBox(height: 28),

                        // Category pie chart
                        _sectionTitle('Tasks by Category'),
                        const SizedBox(height: 16),
                        if (categories.isEmpty)
                          Container(
                            height: 120,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppTheme.divider),
                            ),
                            child: const Text('No tasks yet',
                                style:
                                    TextStyle(color: AppTheme.textSecondary)),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppTheme.divider),
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  height: 160,
                                  width: 160,
                                  child: PieChart(
                                    PieChartData(
                                      sectionsSpace: 2,
                                      centerSpaceRadius: 40,
                                      sections: _pieSections(categories),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: _pieLegend(categories),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  final _pieColors = const [
    AppTheme.accent,
    AppTheme.success,
    AppTheme.warning,
    AppTheme.danger,
    Color(0xFF7C6AF7),
    Color(0xFF38BDF8),
  ];

  List<PieChartSectionData> _pieSections(Map<String, int> cats) {
    final keys = cats.keys.toList();
    final total = cats.values.fold(0, (a, b) => a + b);
    return List.generate(keys.length, (i) {
      final pct = cats[keys[i]]! / total;
      return PieChartSectionData(
        color: _pieColors[i % _pieColors.length],
        value: pct * 100,
        title: '${(pct * 100).toInt()}%',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      );
    });
  }

  List<Widget> _pieLegend(Map<String, int> cats) {
    final keys = cats.keys.toList();
    return List.generate(keys.length, (i) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: _pieColors[i % _pieColors.length],
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                keys[i],
                style:
                    const TextStyle(fontSize: 13, color: AppTheme.textPrimary),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              '${cats[keys[i]]}',
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary),
            ),
          ],
        ),
      );
    });
  }

  Widget _summaryCard(String label, String value, dynamic icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.divider),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: HugeIcon(icon: icon, size: 16, color: color),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
                letterSpacing: -0.5,
              ),
            ),
            Text(
              label,
              style:
                  const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppTheme.textPrimary,
        letterSpacing: -0.3,
      ),
    );
  }
}
