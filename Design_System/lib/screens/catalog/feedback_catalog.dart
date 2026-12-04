import 'package:flutter/material.dart';

import '../../factory/feedback_factory.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

class FeedbackCatalog extends StatelessWidget {
  const FeedbackCatalog({super.key});

  // Fixed previews: the action is drawn but does not make network requests.
  static void _previewRetry() {}

  Widget _preview(String label, Widget component) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.large),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: AppTextStyles.caption),
          const SizedBox(height: AppSpacing.small),
          ExcludeFocus(
            child: IgnorePointer(child: component),
          ),
        ],
      ),
    );
  }

  Widget _property(String name, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.small),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: AppTextStyles.title.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: AppSpacing.xSmall),
          Text(description, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feedback'),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        children: [
          const Text('Feedback Component', style: AppTextStyles.headingLarge),
          const SizedBox(height: AppSpacing.small),
          const Text(
            'Estados de erro e carregamento para telas e seções do Bolin. '
            'Amostras visuais fixas: os botões abaixo não executam ações.',
            style: AppTextStyles.subtitle,
          ),
          const SizedBox(height: AppSpacing.large),
          const Text('1. Variações', style: AppTextStyles.headingMedium),
          const SizedBox(height: AppSpacing.regular),
          _preview('NO CONNECTION • Sem conexão',
              FeedbackFactory.noConnection(onRetry: _previewRetry)),
          _preview('SERVICE ERROR • Erro de serviço',
              FeedbackFactory.serviceError(onRetry: _previewRetry)),
          _preview('TIMEOUT • Tempo esgotado',
              FeedbackFactory.timeout(onRetry: _previewRetry)),
          _preview('LOADING • Carregamento', FeedbackFactory.loading()),
          const Text('2. Sem ação', style: AppTextStyles.headingMedium),
          const SizedBox(height: AppSpacing.regular),
          _preview('SEM CALLBACK • Botão oculto',
              FeedbackFactory.serviceError()),
          const Text('3. Propriedades', style: AppTextStyles.headingMedium),
          _property('type', 'noConnection, serviceError, timeout ou loading.'),
          _property('title / message', 'Título e descrição personalizáveis.'),
          _property('actionText', 'Rótulo da ação. Padrão: Tentar novamente.'),
          _property('onRetry',
              'Callback opcional. Sem callback, o botão não é exibido. '
              'Durante o carregamento, o botão nunca é exibido.'),
          const SizedBox(height: AppSpacing.large),
          const Text('4. Uso', style: AppTextStyles.headingMedium),
          const SizedBox(height: AppSpacing.small),
          const Text(
            'O aplicativo escolhe o estado conforme o resultado da operação '
            'e fornece a ação de nova tentativa. Este componente apenas '
            'apresenta o estado; não monitora a rede nem define prazos de requisição.',
            style: AppTextStyles.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.huge),
        ],
      ),
    );
  }
}
