import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fleetview_ios/core/constants/app_strings.dart';
import 'package:fleetview_ios/data/dummy_data.dart';
import 'package:fleetview_ios/main.dart';
import 'package:fleetview_ios/models/vehicle_model.dart';

void main() {
  testWidgets(
      'Login, status summary pills, vehicle timestamps, MIS report tab (15 vehicles), Profile/Settings, and logout',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const FleetViewApp());

    // Initial screen is LoginScreen with FleetView logo.
    expect(find.byType(Image), findsOneWidget);
    expect(find.text(AppStrings.loginWelcomeTitle), findsOneWidget);

    // Empty submit shows validation errors.
    await tester.tap(find.text(AppStrings.loginButton));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.emptyEmailError), findsOneWidget);
    expect(find.text(AppStrings.emptyPasswordError), findsOneWidget);

    // Invalid credentials show error SnackBar.
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'wrong@gmail.com');
    await tester.enterText(fields.at(1), 'wrongpass');
    await tester.ensureVisible(find.text(AppStrings.loginButton));
    await tester.tap(find.text(AppStrings.loginButton));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.invalidCredentialsError), findsOneWidget);

    // Valid credentials navigate to Home vehicle list.
    await tester.enterText(fields.at(0), AppStrings.validEmail);
    await tester.enterText(fields.at(1), AppStrings.validPassword);
    await tester.ensureVisible(find.text(AppStrings.loginButton));
    await tester.tap(find.text(AppStrings.loginButton));
    await tester.pumpAndSettle();

    // Verify 15 vehicles: 13 moving, 1 stopped, 1 offline.
    expect(DummyData.vehicles.length, 15);
    expect(
      DummyData.vehicles.where((v) => v.status == VehicleStatus.moving).length,
      13,
    );
    expect(
      DummyData.vehicles.where((v) => v.status == VehicleStatus.stopped).length,
      1,
    );
    expect(
      DummyData.vehicles.where((v) => v.status == VehicleStatus.offline).length,
      1,
    );

    // Bottom bar shows Home, MIS, Profile, Settings (no Activity).
    expect(find.text(AppStrings.tabActivity), findsNothing);
    expect(find.text(AppStrings.tabHome), findsOneWidget);
    expect(find.text(AppStrings.tabMis), findsOneWidget);
    expect(find.text(AppStrings.tabProfile), findsOneWidget);
    expect(find.text(AppStrings.tabSettings), findsOneWidget);

    // Status summary pills & timestamps on Home.
    expect(find.text('TOTAL VEHICLES'), findsOneWidget);
    expect(find.text('MOVING'), findsOneWidget);
    expect(find.text('STOPPED'), findsOneWidget);
    expect(find.text('OFFLINE'), findsOneWidget);
    expect(find.text('Updated Date & Time'), findsOneWidget);
    expect(find.text('21 Dec, 03:45 PM'), findsOneWidget);

    // Switch to MIS tab and verify all columns and 15 vehicles.
    await tester.tap(find.text(AppStrings.tabMis));
    await tester.pumpAndSettle();

    expect(find.text('MIS Report'), findsOneWidget);
    expect(find.text('Asset Id'), findsOneWidget);
    expect(find.text('Os'), findsOneWidget);
    expect(find.text('Ra'), findsOneWidget);
    expect(find.text('Rd'), findsOneWidget);
    expect(find.text('Distance'), findsOneWidget);
    expect(find.text('198 km'), findsWidgets);

    // Scroll MIS list to confirm 15th vehicle is rendered.
    final misListScrollable = find.byType(Scrollable).last;
    await tester.scrollUntilVisible(
      find.text('UP32DK7124'),
      250,
      scrollable: misListScrollable,
    );
    expect(find.text('UP32DK7124'), findsOneWidget);
    expect(find.text('151 km'), findsOneWidget);

    // Tap a vehicle row in MIS to open VehicleDetailScreen.
    await tester.tap(find.text('UP32DK7124'));
    await tester.pumpAndSettle();
    expect(find.text('TRIP FOR UP32DK7124'), findsOneWidget);
    await tester.tap(find.byIcon(CupertinoIcons.back));
    await tester.pumpAndSettle();

    // Switch to Settings and Profile tabs, then log out.
    await tester.tap(find.text(AppStrings.tabSettings));
    await tester.pumpAndSettle();
    expect(find.text('Push Notifications'), findsOneWidget);

    await tester.tap(find.text(AppStrings.tabProfile));
    await tester.pumpAndSettle();
    expect(find.text('Alex Morgan'), findsNWidgets(2));

    final signOutButton = find.text('Sign Out');
    await tester.ensureVisible(signOutButton);
    await tester.tap(signOutButton);
    await tester.pumpAndSettle();

    expect(find.byType(CupertinoAlertDialog), findsOneWidget);
    await tester.tap(
      find.widgetWithText(CupertinoDialogAction, AppStrings.confirm),
    );
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.loginWelcomeTitle), findsOneWidget);
  });

  testWidgets('Responsive Home and MIS report on iPhone SE viewport (375x667)',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 667);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const FleetViewApp());
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), AppStrings.validEmail);
    await tester.enterText(fields.at(1), AppStrings.validPassword);
    await tester.ensureVisible(find.text(AppStrings.loginButton));
    await tester.tap(find.text(AppStrings.loginButton));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.tabMis));
    await tester.pumpAndSettle();
    expect(find.text('MIS Report'), findsOneWidget);
    expect(find.text('198 km'), findsWidgets);
  });
}
