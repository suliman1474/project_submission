import 'package:flutter/material.dart';
import '../dashboard/controller/dashboard_controller.dart';


class DashboardTopbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final DashboardController controller;
  final bool showLogout;

  const DashboardTopbar({
    super.key,
    required this.title,
    required this.controller,
    this.showLogout = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,

      centerTitle: true,
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        if (showLogout)
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: controller.logout,
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}