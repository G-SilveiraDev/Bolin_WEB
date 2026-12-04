
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

import '../../factory/selection_factory.dart';
import '../../components/selection/selection_component.dart';
import '../../view_model/selection_view_model.dart';

class SelectionCatalog extends StatelessWidget {
  const SelectionCatalog({super.key});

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

  // Impede interações com os exemplos.
  Widget _staticPreview(Widget child) {
    return IgnorePointer(child: child);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selection'),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(
          AppSpacing.screenHorizontal,
        ),
        children: [
          const Text(
            'Selection Component',
            style: AppTextStyles.headingLarge,
          ),

          const SizedBox(
            height: AppSpacing.small,
          ),

          const Text(
            'Catálogo de variações, estados e '
            'propriedades dos componentes de seleção.',
            style: AppTextStyles.subtitle,
          ),

          // =========================
          // VARIAÇÕES
          // =========================

          _sectionTitle('1. Variações'),

          _variantLabel('MATCH SELECTION'),

          _staticPreview(
            SelectionFactory.match(
              teamName: 'Flamengo x Palmeiras',
              isSelected: false,
              onTap: _previewAction,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('PARTICIPANT SELECTION'),

          _staticPreview(
            SelectionFactory.participant(
              name: 'João Silva',
              isSelected: false,
              onTap: _previewAction,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('WINNER SELECTION'),

          _staticPreview(
            SelectionFactory.winner(
              name: 'Maria Oliveira',
              isSelected: true,
              onTap: _previewAction,
            ),
          ),

          // =========================
          // ESTADOS
          // =========================

          _sectionTitle('2. Estados'),

          _variantLabel('UNSELECTED'),

          _staticPreview(
            const SelectionComponent(
              viewModel: SelectionViewModel(
                title: 'Não selecionado',
                subtitle: 'Estado padrão',
                isSelected: false,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('SELECTED'),

          _staticPreview(
            const SelectionComponent(
              viewModel: SelectionViewModel(
                title: 'Selecionado',
                subtitle: 'Opção ativa',
                isSelected: true,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('DISABLED'),

          _staticPreview(
            const SelectionComponent(
              viewModel: SelectionViewModel(
                title: 'Indisponível',
                subtitle: 'Seleção desabilitada',
                isSelected: false,
                isEnabled: false,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('SELECTED WITH ICON'),

          _staticPreview(
            const SelectionComponent(
              viewModel: SelectionViewModel(
                title: 'Vencedor confirmado',
                subtitle: 'Opção selecionada',
                isSelected: true,
                icon: Icons.emoji_events,
              ),
            ),
          ),

          // =========================
          // PROPRIEDADES
          // =========================

          _sectionTitle('3. Propriedades'),

          _propertyRow(
            'title',
            'Título principal da opção',
          ),

          _propertyRow(
            'subtitle',
            'Descrição complementar',
          ),

          _propertyRow(
            'isSelected',
            'true / false',
          ),

          _propertyRow(
            'isEnabled',
            'true / false',
          ),

          _propertyRow(
            'icon',
            'Ícone personalizado',
          ),

          _propertyRow(
            'onTap',
            'Callback ao selecionar',
          ),

          const SizedBox(height: AppSpacing.huge),
        ],
      ),
    );
  }
}
