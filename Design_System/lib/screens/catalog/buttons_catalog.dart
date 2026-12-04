
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

import '../../factory/button_factory.dart';
import '../../components/buttons/button_component.dart';
import '../../view_model/button_view_model.dart';

class ButtonsCatalog extends StatelessWidget {
  const ButtonsCatalog({super.key});

  // Callback apenas para apresentar o estado normal.
  // Nenhuma ação do aplicativo será executada.
  void _previewAction() {}

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.large,
        bottom: AppSpacing.regular,
      ),
      child: Text(
        title,
        style: AppTextStyles.headingMedium,
      ),
    );
  }

  Widget _variantLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.small,
      ),
      child: Text(
        label,
        style: AppTextStyles.caption.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _preview(Widget child) {
    return SizedBox(
      width: double.infinity,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons'),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(
          AppSpacing.screenHorizontal,
        ),
        children: [
          const Text(
            'Button Component',
            style: AppTextStyles.headingLarge,
          ),

          const SizedBox(height: AppSpacing.small),

          const Text(
            'Catálogo de estilos, variações e estados '
            'do componente de botão.',
            style: AppTextStyles.subtitle,
          ),

          // =========================
          // VARIAÇÕES
          // =========================

          _sectionTitle('1. Variações'),

          _variantLabel('PRIMARY'),

          _preview(
            ButtonFactory.primary(
              text: 'Primary Button',
              onPressed: _previewAction,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('SECONDARY'),

          _preview(
            ButtonFactory.secondary(
              text: 'Secondary Button',
              onPressed: _previewAction,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('OUTLINED'),

          _preview(
            ButtonFactory.outlined(
              text: 'Outlined Button',
              onPressed: _previewAction,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('TEXT'),

          _preview(
            ButtonFactory.text(
              text: 'Text Button',
              onPressed: _previewAction,
            ),
          ),

          // =========================
          // ESTADOS
          // =========================

          _sectionTitle('2. Estados'),

          _variantLabel('NORMAL'),

          _preview(
            ButtonFactory.primary(
              text: 'Normal',
              onPressed: _previewAction,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('DISABLED'),

          _preview(
            const ButtonComponent(
              viewModel: ButtonViewModel(
                text: 'Disabled',
                isEnabled: false,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('LOADING'),

          _preview(
            const ButtonComponent(
              viewModel: ButtonViewModel(
                text: 'Loading',
                isLoading: true,
              ),
            ),
          ),

          // =========================
          // PROPRIEDADES
          // =========================

          _sectionTitle('3. Propriedades'),

          _propertyRow(
            'text',
            'Texto exibido no botão',
          ),

          _propertyRow(
            'type',
            'primary, secondary, outlined, text',
          ),

          _propertyRow(
            'isEnabled',
            'true / false',
          ),

          _propertyRow(
            'isLoading',
            'true / false',
          ),

          _propertyRow(
            'onPressed',
            'Callback ao pressionar',
          ),

          const SizedBox(height: AppSpacing.huge),
        ],
      ),
    );
  }

  Widget _propertyRow(
    String property,
    String description,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.medium,
      ),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.border,
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              property,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              description,
              style: AppTextStyles.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
