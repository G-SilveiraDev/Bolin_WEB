
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

import '../../factory/status_factory.dart';

class StatusCatalog extends StatelessWidget {
  const StatusCatalog({super.key});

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
        crossAxisAlignment: CrossAxisAlignment.start,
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

  Widget _statusPreview({
    required String label,
    required Widget status,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _variantLabel(label),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(
            AppSpacing.regular,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(
              AppSpacing.radiusMedium,
            ),
            border: Border.all(
              color: AppColors.border,
            ),
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              status,

              const SizedBox(
                height: AppSpacing.medium,
              ),

              Text(
                description,
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),

        const SizedBox(
          height: AppSpacing.large,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Status'),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(
          AppSpacing.screenHorizontal,
        ),
        children: [
          const Text(
            'Status Component',
            style: AppTextStyles.headingLarge,
          ),

          const SizedBox(
            height: AppSpacing.small,
          ),

          const Text(
            'Catálogo de indicadores visuais '
            'utilizados para representar estados '
            'dos bolões e apostas.',
            style: AppTextStyles.subtitle,
          ),

          // =========================
          // VARIAÇÕES
          // =========================

          _sectionTitle('1. Variações'),

          _statusPreview(
            label: 'ACTIVE',
            status: StatusFactory.active(),
            description:
                'Indica que o bolão está em andamento.',
          ),

          _statusPreview(
            label: 'PENDING',
            status: StatusFactory.pending(),
            description:
                'Indica uma aposta ou operação pendente.',
          ),

          _statusPreview(
            label: 'FINISHED',
            status: StatusFactory.finished(),
            description:
                'Indica que o bolão foi encerrado.',
          ),

          _statusPreview(
            label: 'CANCELLED',
            status: StatusFactory.cancelled(),
            description:
                'Indica uma operação cancelada.',
          ),

          // =========================
          // CORES
          // =========================

          _sectionTitle('2. Cores dos estados'),

          _colorRow(
            'Active',
            AppColors.success,
            'AppColors.success',
          ),

          _colorRow(
            'Pending',
            AppColors.warning,
            'AppColors.warning',
          ),

          _colorRow(
            'Finished',
            AppColors.textSecondary,
            'AppColors.textSecondary',
          ),

          _colorRow(
            'Cancelled',
            AppColors.error,
            'AppColors.error',
          ),

          // =========================
          // PROPRIEDADES
          // =========================

          _sectionTitle('3. Propriedades'),

          _propertyRow(
            'text',
            'Texto exibido no indicador',
          ),

          _propertyRow(
            'type',
            'active, pending, finished, cancelled',
          ),

          const SizedBox(
            height: AppSpacing.huge,
          ),
        ],
      ),
    );
  }

  Widget _colorRow(
    String name,
    Color color,
    String token,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.medium,
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(
                AppSpacing.radiusSmall,
              ),
            ),
          ),

          const SizedBox(
            width: AppSpacing.medium,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bodyMedium,
                ),
                Text(
                  token,
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
