import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  final VoidCallback onMenuPressed;

  const NavBar({super.key, required this.onMenuPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: onMenuPressed,
          icon: const Icon(Icons.menu, color: Colors.black),
        ),
      ],
    );
  }
}
