
import 'package:flutter/material.dart';

class SelectionViewModel {
  final String title;
  final String? subtitle;
  final bool isSelected;
  final bool isEnabled;
  final IconData? icon;
  final VoidCallback? onTap;

  const SelectionViewModel({
    required this.title,
    this.subtitle,
    this.isSelected = false,
    this.isEnabled = true,
    this.icon,
    this.onTap,
  });
}
