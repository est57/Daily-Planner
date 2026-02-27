// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:daily_planner/main.dart';

void main() {
  testWidgets('Daily Planner App loads and displays home screen',
      (WidgetTester tester) async {
    // Initialize services as done in main()
    await storageService.init();
    await notificationService.init();
    
    // Pump the app widget
    await tester.pumpWidget(const DailyPlannerApp());
    
    // Wait a bit for the UI to render
    await tester.pump(const Duration(seconds: 1));

    // Verify that the app loads and displays the Daily Planner UI
    expect(find.text('Today'), findsWidgets); // Bottom nav label
    expect(find.text('Overview'), findsWidgets); // Analytics screen title
  });
}

