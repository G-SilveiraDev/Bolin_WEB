
import 'package:flutter/material.dart';

import '../components/selection/selection_component.dart';
import '../view_model/selection_view_model.dart';

class SelectionFactory {
  static SelectionComponent create({
    required String title,
    String? subtitle,
    bool isSelected = false,
    bool isEnabled = true,
    IconData? icon,
    VoidCallback? onTap,
  }) {
    return SelectionComponent(
      viewModel: SelectionViewModel(
        title: title,
        subtitle: subtitle,
        isSelected: isSelected,
        isEnabled: isEnabled,
        icon: icon,
        onTap: onTap,
      ),
    );
  }

  static SelectionComponent match({
    required String teamName,
    required bool isSelected,
    VoidCallback? onTap,
  }) {
    return create(
      title: teamName,
      icon: Icons.sports_soccer,
      isSelected: isSelected,
      onTap: onTap,
    );
  }

  static SelectionComponent participant({
    required String name,
    required bool isSelected,
    VoidCallback? onTap,
  }) {
    return create(
      title: name,
      icon: Icons.person_outline,
      isSelected: isSelected,
      onTap: onTap,
    );
  }

  static SelectionComponent winner({
    required String name,
    required bool isSelected,
    VoidCallback? onTap,
  }) {
    return create(
      title: name,
      subtitle: 'Selecionar vencedor',
      icon: Icons.emoji_events_outlined,
      isSelected: isSelected,
      onTap: onTap,
    );
  }
}
