import 'package:flutter/material.dart';

import '../routes.dart';

class AppNavigationBar extends StatelessWidget {
  final int selectedIndex;

  const AppNavigationBar({super.key, required this.selectedIndex});

  void onSelected(BuildContext context, int index) {
    final current = ModalRoute.of(context)?.settings.name;
    if (index == 0) {
      Navigator.popUntil(context, ModalRoute.withName(Routes.home));
    } else if (current == Routes.home) {
      Navigator.pushNamed(context, Routes.profile);
    } else if (current == Routes.detail) {
      Navigator.pushReplacementNamed(context, Routes.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      backgroundColor: Colors.lightGreen.shade100,
      indicatorColor: Colors.lightGreenAccent,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      height: 56,
      selectedIndex: selectedIndex,
      onDestinationSelected: (index) => onSelected(context, index),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Главная',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Профиль',
        ),
      ],
    );
  }
}
