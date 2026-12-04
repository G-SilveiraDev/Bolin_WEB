
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'catalog/buttons_catalog.dart';
import 'catalog/inputs_catalog.dart';
import 'catalog/cards_catalog.dart';
import 'catalog/status_catalog.dart';
import 'catalog/feedback_catalog.dart';
import 'catalog/navigation_catalog.dart';
import 'catalog/selection_catalog.dart';

class DesignSystemShowcase extends StatelessWidget {
  const DesignSystemShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bolin Design System'),
        backgroundColor: AppColors.surface,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(
          AppSpacing.screenHorizontal,
        ),
        children: [
          const Text(
            'Biblioteca de Componentes',
            style: AppTextStyles.headingLarge,
          ),

          const SizedBox(height: AppSpacing.small),

          const Text(
            'Selecione um componente para visualizar '
            'seus estilos, variações e propriedades.',
            style: AppTextStyles.subtitle,
          ),

          const SizedBox(height: AppSpacing.large),

          _buildCategory(
            context,
            title: 'Buttons',
            description: 'Tipos, estados e estilos',
            icon: Icons.smart_button,
          ),

          _buildCategory(
            context,
            title: 'Inputs',
            description: 'Campos, tipos e estados',
            icon: Icons.text_fields,
          ),

          _buildCategory(
            context,
            title: 'Cards',
            description: 'Estruturas e conteúdos',
            icon: Icons.credit_card,
          ),

          _buildCategory(
            context,
            title: 'Status',
            description: 'Indicadores e cores',
            icon: Icons.label_outline,
          ),

          _buildCategory(
            context,
            title: 'Feedback',
            description: 'Erros e carregamento',
            icon: Icons.info_outline,
          ),

          _buildCategory(
            context,
            title: 'Navigation',
            description: 'Itens e estados de navegação',
            icon: Icons.menu,
          ),

          _buildCategory(
            context,
            title: 'Selection',
            description: 'Opções selecionáveis',
            icon: Icons.check_circle_outline,
          ),
        ],
      ),
    );
  }

  Widget _buildCategory(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.medium,
      ),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.all(
            AppSpacing.regular,
          ),
          leading: Icon(
            icon,
            color: AppColors.primary,
            size: 28,
          ),
          title: Text(
            title,
            style: AppTextStyles.title,
          ),
          subtitle: Text(
            description,
            style: AppTextStyles.subtitle,
          ),
          trailing: const Icon(
            Icons.chevron_right,
            color: AppColors.textSecondary,
          ),
          onTap: () {
            if (title == 'Buttons') {
              Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ButtonsCatalog(),
              ),
            );
            } else if (title == 'Inputs') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const InputsCatalog(),
              ),
            );
            } else if (title == 'Cards') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CardsCatalog(),
              ),
            );
          } else if (title == 'Status') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const StatusCatalog(),
              ),
            );
          } else if (title == 'Feedback') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FeedbackCatalog(),
              ),
            );
          } else if (title == 'Navigation') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NavigationCatalog(),
              ),
            );
          } else if (title == 'Selection') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SelectionCatalog(),
              ),
            );
            } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Catálogo de $title será implementado '
                  'nas próximas etapas.',
                ),
              ),
            );
          }
        },
        ),
      ),
    );
  }
}
