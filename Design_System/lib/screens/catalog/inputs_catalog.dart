
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

import '../../factory/input_factory.dart';
import '../../components/inputs/input_component.dart';
import '../../view_model/input_view_model.dart';

class InputsCatalog extends StatelessWidget {
  const InputsCatalog({super.key});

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

  // Impede interações com os campos de amostra.
  // Mantém a aparência visual dos componentes.
  Widget _staticPreview(Widget child) {
    return IgnorePointer(
      child: child,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inputs'),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(
          AppSpacing.screenHorizontal,
        ),
        children: [
          const Text(
            'Input Component',
            style: AppTextStyles.headingLarge,
          ),

          const SizedBox(height: AppSpacing.small),

          const Text(
            'Catálogo de tipos, estilos e estados '
            'dos campos de entrada.',
            style: AppTextStyles.subtitle,
          ),

          // =========================
          // VARIAÇÕES
          // =========================

          _sectionTitle('1. Variações'),

          _variantLabel('TEXT'),

          _staticPreview(
            InputFactory.text(
              label: 'Nome completo',
              hint: 'Digite seu nome',
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('EMAIL'),

          _staticPreview(
            InputFactory.email(
              label: 'E-mail',
              hint: 'exemplo@email.com',
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('PASSWORD'),

          _staticPreview(
            InputFactory.password(
              label: 'Senha',
              hint: 'Digite sua senha',
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('NUMBER'),

          _staticPreview(
            InputFactory.number(
              label: 'Valor da aposta',
              hint: 'Digite o valor',
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('MULTILINE'),

          _staticPreview(
            InputFactory.multiline(
              label: 'Descrição',
              hint: 'Descrição do bolão',
              maxLines: 4,
            ),
          ),

          // =========================
          // ESTADOS
          // =========================

          _sectionTitle('2. Estados'),

          _variantLabel('EMPTY'),

          _staticPreview(
            InputFactory.text(
              label: 'Campo vazio',
              hint: 'Digite uma informação',
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('FILLED'),

          _staticPreview(
            InputComponent(
              viewModel: InputViewModel(
                label: 'Nome completo',
                controller: TextEditingController(
                  text: 'João Silva',
                ),
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('DISABLED'),

          _staticPreview(
            const InputComponent(
              viewModel: InputViewModel(
                label: 'Campo desabilitado',
                hint: 'Não disponível',
                isEnabled: false,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.large),

          _variantLabel('WITH ICON'),

          _staticPreview(
            const InputComponent(
              viewModel: InputViewModel(
                label: 'Pesquisar',
                hint: 'Buscar bolões',
                prefixIcon: Icons.search,
              ),
            ),
          ),

          // =========================
          // PROPRIEDADES
          // =========================

          _sectionTitle('3. Propriedades'),

          _propertyRow(
            'label',
            'Texto de identificação do campo',
          ),

          _propertyRow(
            'hint',
            'Texto de orientação',
          ),

          _propertyRow(
            'type',
            'text, email, password, number, multiline',
          ),

          _propertyRow(
            'controller',
            'Controlador do conteúdo',
          ),

          _propertyRow(
            'onChanged',
            'Callback de alteração',
          ),

          _propertyRow(
            'validator',
            'Validação do conteúdo',
          ),

          _propertyRow(
            'isEnabled',
            'true / false',
          ),

          _propertyRow(
            'maxLines',
            'Quantidade de linhas',
          ),

          _propertyRow(
            'prefixIcon',
            'Ícone inicial do campo',
          ),

          const SizedBox(height: AppSpacing.huge),
        ],
      ),
    );
  }
}
