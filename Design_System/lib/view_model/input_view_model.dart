
import 'package:flutter/material.dart';

enum InputType {
  text,
  email,
  password,
  number,
  multiline,
}

class InputViewModel {
  final String label;
  final String? hint;
  final InputType type;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final bool isEnabled;
  final int maxLines;
  final IconData? prefixIcon;

  const InputViewModel({
    required this.label,
    this.hint,
    this.type = InputType.text,
    this.controller,
    this.onChanged,
    this.validator,
    this.isEnabled = true,
    this.maxLines = 1,
    this.prefixIcon,
  });
}
