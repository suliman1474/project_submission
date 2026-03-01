import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class SocialButtons extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final VoidCallback onTap;
  final bool isGoogle; // To handle the specific sizing for the Google 'G' icon

  const SocialButtons({
    super.key,
    required this.icon,
    required this.backgroundColor,
    required this.onTap,
    this.isGoogle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: isGoogle ? 40 : 30, // Matches your UI scaling
          ),
        ),
      ),
    );
  }
}
