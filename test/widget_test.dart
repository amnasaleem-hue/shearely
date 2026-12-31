// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as flutter;

import 'package:sharely/main.dart';
import 'package:sharely/features/admin/admin_screens.dart';
import 'package:sharely/features/explore/explore_screen.dart';
import 'package:sharely/features/explore/search_users_screen.dart';
import 'package:sharely/features/navigation/main_navigation.dart';
import 'package:sharely/features/messages/messages_screen.dart';
import 'package:sharely/features/notifications/notifications_screen.dart';
import 'package:sharely/features/notifications/requests_screen.dart';
import 'package:sharely/features/posts/create_post_screen.dart';
import 'package:sharely/features/posts/post_detail_screen.dart';
import 'package:sharely/features/profile/followers_screen.dart';
import 'package:sharely/features/reels/reels_screen.dart';

void main() {
  testWidgets('Login screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SharelyApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);
    expect(find.text('Create new account'), findsOneWidget);
  });

  testWidgets('Reference images load on feed and profile screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const flutter.MaterialApp(home: MainNavigation()));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Maya Lin'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Edit Profile').first);
    await tester.pumpAndSettle();
    expect(find.text('JPG or PNG, max 10 MB'), findsOneWidget);
    expect(tester.takeException(), isNull);

    flutter.Navigator.of(tester.element(find.text('JPG or PNG, max 10 MB')))
        .pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('noah.frames').first);
    await tester.pumpAndSettle();
    expect(find.text('Noah Brooks'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Remaining reference screens render their bundled assets', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const flutter.Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final screens = <(String, flutter.Widget)>[
      ('Create Post', const CreatePostScreen()),
      ('Post Details', const PostDetailScreen()),
      ('Explore', const ExploreScreen()),
      ('Search Users', const SearchUsersScreen()),
      ('Reels', const ReelsScreen()),
      ('Notifications', const NotificationsScreen()),
      ('Follow Requests', const RequestsScreen()),
      ('Followers', const FollowersScreen()),
      ('Messages', const MessagesScreen()),
      ('Admin Overview', const AdminOverviewScreen()),
      ('Admin Users', const AdminUsersScreen()),
      ('Admin Moderation', const AdminModerationScreen()),
    ];

    for (final screen in screens) {
      await tester.pumpWidget(flutter.MaterialApp(home: screen.$2));
      await tester.pumpAndSettle();
      final error = tester.takeException();
      expect(error, isNull, reason: '${screen.$1} screen');
    }
  });

  testWidgets('Explore, create, and notifications routes respond to taps', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const flutter.Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const flutter.MaterialApp(home: MainNavigation()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(flutter.TextField).first);
    await tester.pumpAndSettle();
    expect(find.text('People'), findsNWidgets(2));
    expect(tester.takeException(), isNull);

    await tester.tap(find.byIcon(flutter.Icons.arrow_back).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reels').last);
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Chasing the last 20 minutes of golden hour down Venice boardwalk.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(flutter.Icons.add).first);
    await tester.pumpAndSettle();
    expect(find.text('New post'), findsOneWidget);
    await tester.tap(find.text('Choose from Gallery'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Share Post'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(flutter.Icons.favorite_border).first);
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsOneWidget);
    await tester.tap(find.text('Requests (3)'));
    await tester.pumpAndSettle();
    expect(find.text('Follow Requests'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Logging out from Edit Profile returns to Login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const flutter.MaterialApp(home: MainNavigation()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit Profile').first);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Log out'),
      300,
      scrollable: find
          .descendant(
            of: find.byType(flutter.ListView).last,
            matching: find.byType(flutter.Scrollable),
          )
          .first,
    );
    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email or username'), findsOneWidget);
    expect(find.text('Profile'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
