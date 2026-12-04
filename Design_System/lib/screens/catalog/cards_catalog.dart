
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

import '../../factory/card_factory.dart';
import '../../factory/status_factory.dart';

class CardsCatalog extends StatelessWidget {
  const CardsCatalog({super.key});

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cards'),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(
          AppSpacing.screenHorizontal,
        ),
        children: [
          const Text(
            'Card Component',
            style: AppTextStyles.headingLarge,
          ),

          const SizedBox(height: AppSpacing.small),

          const Text(
            'Catálogo de estruturas, conteúdos e '
            'propriedades dos cartões reutilizáveis.',
            style: AppTextStyles.subtitle,
          ),

          // =========================
          // VARIAÇÕES
          // =========================

          _sectionTitle('1. Variações'),

          // CARTÃO DE BOLÃO

          _variantLabel('POOL CARD'),

          CardFactory.create(
            title: 'Bolão EXEMPLO',
            subtitle: '12 participantes',
            leading: const Icon(
              Icons.emoji_events_outlined,
              color: AppColors.primary,
            ),
            trailing: StatusFactory.active(),
            content: const Text(
              'Premiação: R\$ 500,00',
              style: AppTextStyles.bodyMedium,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          // CARTÃO DE PARTIDA

          _variantLabel('EVENT CARD'),

          CardFactory.create(
            title: 'EVENTO COMPETIÇÃO',
            subtitle: '15/11/2026 - 16:00',
            leading: const Icon(
              Icons.emoji_events_outlined,
              color: AppColors.primary,
            ),
            content: const Text(
              'CATEGORIA EVENTO',
              style: AppTextStyles.bodySmall,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          // CARTÃO DE PREMIAÇÃO

          _variantLabel('PRIZE CARD'),

          CardFactory.create(
            title: 'Premiação acumulada',
            leading: const Icon(
              Icons.emoji_events,
              color: AppColors.primary,
            ),
            content: const Text(
              'R\$ 1.500,00',
              style: AppTextStyles.moneyLarge,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          // CARTÃO DE PARTICIPANTE

          _variantLabel('PARTICIPANT CARD'),

          CardFactory.create(
            title: 'João Silva',
            subtitle: 'Participante',
            leading: const CircleAvatar(
              backgroundColor: AppColors.surfaceSecondary,
              child: Icon(
                Icons.person,
                color: AppColors.primary,
              ),
            ),
            trailing: const Text(
              'R\$ 50,00',
              style: AppTextStyles.bodyMedium,
            ),
          ),

          // =========================
          // CONFIGURAÇÕES
          // =========================

          _sectionTitle('2. Configurações'),

          _variantLabel('BASIC CARD'),

          CardFactory.create(
            title: 'Cartão básico',
            subtitle: 'Título e descrição',
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('CARD WITH ICON'),

          CardFactory.create(
            title: 'Cartão com ícone',
            subtitle: 'Elemento visual à esquerda',
            leading: const Icon(
              Icons.info_outline,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('CUSTOM CONTENT'),

          CardFactory.create(
            title: 'Informações adicionais',
            content: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Participantes: 12',
                  style: AppTextStyles.bodyMedium,
                ),
                SizedBox(height: AppSpacing.small),
                Text(
                  'Valor por aposta: R\$ 50,00',
                  style: AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('CARD WITH ACTION'),

          // A ação é intencionalmente vazia:
          // o catálogo não executa operações.
          CardFactory.create(
            title: 'Cartão selecionável',
            subtitle: 'Exemplo com callback onTap',
            trailing: const Icon(
              Icons.chevron_right,
              color: AppColors.primary,
            ),
            onTap: () {},
          ),

          // =========================
          // PROPRIEDADES
          // =========================

          _sectionTitle('3. Propriedades'),

          _propertyRow(
            'title',
            'Título principal do cartão',
          ),

          _propertyRow(
            'subtitle',
            'Descrição complementar',
          ),

          _propertyRow(
            'leading',
            'Widget exibido à esquerda',
          ),

          _propertyRow(
            'trailing',
            'Widget exibido à direita',
          ),

          _propertyRow(
            'content',
            'Conteúdo personalizado',
          ),

          _propertyRow(
            'onTap',
            'Callback de seleção',
          ),

          _propertyRow(
            'padding',
            'Espaçamento interno',
          ),

          const SizedBox(height: AppSpacing.huge),
        ],
      ),
    );
  }
}
