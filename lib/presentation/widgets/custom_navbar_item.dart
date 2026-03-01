import 'package:flutter/material.dart';

class CustomNavbarItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final bool isActive;
  final Color activeColor;
  final Color inactiveColor;

  const CustomNavbarItem({
    super.key,
    required this.iconPath,
    required this.label,
    required this.isActive,
    this.activeColor = const Color(0xFFD34E88), // Brand Pink
    this.inactiveColor = Colors.white70,       // Dimmed white
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Image.asset(
            iconPath,
            height: 24,
            width: 24,
            // Applies the color to the PNG transparently
            color: isActive ? activeColor : inactiveColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: isActive ? activeColor : inactiveColor,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}