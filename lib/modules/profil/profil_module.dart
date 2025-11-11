import 'package:flutter/material.dart';
import 'screens/profile_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/view_progress_screen.dart';

final Map<String, WidgetBuilder> profilRoutes = {
  '/profile': (context) {
    final arg = ModalRoute.of(context)!.settings.arguments;
    final userId = arg is String ? arg : 'default_user_id';
    return ProfileScreen(userId: userId);
  },
  '/edit-profile': (context) => const EditProfileScreen(),
  '/view-progress': (context) => const ViewProgressScreen(),
};
