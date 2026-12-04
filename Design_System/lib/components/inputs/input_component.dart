
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../view_model/input_view_model.dart';

class InputComponent extends StatelessWidget {
  final InputViewModel viewModel;

  const InputComponent({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: viewModel.controller,
      enabled: viewModel.isEnabled,
      keyboardType: _getKeyboardType(),
      obscureText: viewModel.type == InputType.password,
      maxLines: viewModel.type == InputType.password
          ? 1
          : viewModel.maxLines,
      onChanged: viewModel.onChanged,
      validator: viewModel.validator,
      style: AppTextStyles.bodyMedium,
      decoration: InputDecoration(
        labelText: viewModel.label,
        hintText: viewModel.hint,
        prefixIcon: viewModel.prefixIcon != null
            ? Icon(
                viewModel.prefixIcon,
                color: AppColors.textSecondary,
              )
            : null,
        contentPadding: const EdgeInsets.all(
          AppSpacing.inputPadding,
        ),
      ),
    );
  }

  TextInputType _getKeyboardType() {
    switch (viewModel.type) {
      case InputType.text:
        return TextInputType.text;

      case InputType.email:
        return TextInputType.emailAddress;

      case InputType.password:
        return TextInputType.visiblePassword;

      case InputType.number:
        return const TextInputType.numberWithOptions(
          decimal: true,
        );

      case InputType.multiline:
        return TextInputType.multiline;
    }
  }
}
