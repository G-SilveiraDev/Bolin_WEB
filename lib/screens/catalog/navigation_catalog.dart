
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

import '../../factory/navigation_factory.dart';
import '../../components/navigation/navigation_component.dart';
import '../../view_model/navigation_view_model.dart';

class NavigationCatalog extends StatelessWidget {
  const NavigationCatalog({super.key});

  void _previewAction(int index) {}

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

  Widget _staticPreview(Widget child) {
    return IgnorePointer(
      child: child,
    );
  }

  Widget _navigationPreview(Widget navigation) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(
          AppSpacing.radiusMedium,
        ),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: _staticPreview(navigation),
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
            width: 125,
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
        title: const Text('Navigation'),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(
          AppSpacing.screenHorizontal,
        ),
        children: [
          const Text(
            'Navigation Component',
            style: AppTextStyles.headingLarge,
          ),

          const SizedBox(height: AppSpacing.small),

          const Text(
            'Catálogo de variações, itens e estados '
            'da barra de navegação inferior.',
            style: AppTextStyles.subtitle,
          ),

          // =========================
          // VARIAÇÕES
          // =========================

          _sectionTitle('1. Variações'),

          _variantLabel('MAIN NAVIGATION'),

          _navigationPreview(
            NavigationFactory.main(
              selectedIndex: 0,
              onItemSelected: _previewAction,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('CUSTOM NAVIGATION'),

          _navigationPreview(
            NavigationComponent(
              viewModel: NavigationViewModel(
                selectedIndex: 0,
                items: const [
                  NavigationItem(
                    label: 'Início',
                    icon: Icons.home_outlined,
                  ),
                  NavigationItem(
                    label: 'Buscar',
                    icon: Icons.search,
                  ),
                  NavigationItem(
                    label: 'Perfil',
                    icon: Icons.person_outline,
                  ),
                ],
                onItemSelected: _previewAction,
              ),
            ),
          ),

          // =========================
          // ESTADOS
          // =========================

          _sectionTitle('2. Estados'),

          _variantLabel('SELECTED INDEX: 0'),

          _navigationPreview(
            NavigationFactory.main(
              selectedIndex: 0,
              onItemSelected: _previewAction,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('SELECTED INDEX: 1'),

          _navigationPreview(
            NavigationFactory.main(
              selectedIndex: 1,
              onItemSelected: _previewAction,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('SELECTED INDEX: 2'),

          _navigationPreview(
            NavigationFactory.main(
              selectedIndex: 2,
              onItemSelected: _previewAction,
            ),
          ),

          // =========================
          // PROPRIEDADES
          // =========================

          _sectionTitle('3. Propriedades'),

          _propertyRow(
            'selectedIndex',
            'Índice do item selecionado',
          ),

          _propertyRow(
            'items',
            'Lista de itens de navegação',
          ),

          _propertyRow(
            'onItemSelected',
            'Callback ao selecionar um item',
          ),

          _sectionTitle('4. NavigationItem'),

          _propertyRow(
            'label',
            'Texto exibido no item',
          ),

          _propertyRow(
            'icon',
            'Ícone exibido no item',
          ),

          const SizedBox(height: AppSpacing.huge),
        ],
      ),
    );
  }
}
