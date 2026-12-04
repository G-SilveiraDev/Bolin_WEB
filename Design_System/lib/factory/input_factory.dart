
import 'package:flutter/material.dart';

import '../components/inputs/input_component.dart';
import '../view_model/input_view_model.dart';

class InputFactory {
  static InputComponent create({
    required String label,
    String? hint,
    InputType type = InputType.text,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
    String? Function(String?)? validator,
    bool isEnabled = true,
    int maxLines = 1,
    IconData? prefixIcon,
  }) {
    return InputComponent(
      viewModel: InputViewModel(
        label: label,
        hint: hint,
        type: type,
        controller: controller,
        onChanged: onChanged,
        validator: validator,
        isEnabled: isEnabled,
        maxLines: maxLines,
        prefixIcon: prefixIcon,
      ),
    );
  }

  static InputComponent text({
    required String label,
    String? hint,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
    String? Function(String?)? validator,
  }) {
    return create(
      label: label,
      hint: hint,
      controller: controller,
      onChanged: onChanged,
      validator: validator,
      type: InputType.text,
    );
  }

  static InputComponent email({
    required String label,
    String? hint,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
    String? Function(String?)? validator,
  }) {
    return create(
      label: label,
      hint: hint,
      controller: controller,
      onChanged: onChanged,
      validator: validator,
      type: InputType.email,
    );
  }

  static InputComponent password({
    required String label,
    String? hint,
    TextEditingController? controller,
    String? Function(String?)? validator,
  }) {
    return create(
      label: label,
      hint: hint,
      controller: controller,
      validator: validator,
      type: InputType.password,
    );
  }

  static InputComponent number({
    required String label,
    String? hint,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
    String? Function(String?)? validator,
  }) {
    return create(
      label: label,
      hint: hint,
      controller: controller,
      onChanged: onChanged,
      validator: validator,
      type: InputType.number,
    );
  }

  static InputComponent multiline({
    required String label,
    String? hint,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
    String? Function(String?)? validator,
    int maxLines = 4,
  }) {
    return create(
      label: label,
      hint: hint,
      controller: controller,
      onChanged: onChanged,
      validator: validator,
      type: InputType.multiline,
      maxLines: maxLines,
    );
  }
}
