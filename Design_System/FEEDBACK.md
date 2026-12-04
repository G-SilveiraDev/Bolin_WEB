# Estados de erro e carregamento

Abra o aplicativo e selecione **Feedback** na Biblioteca de Componentes.
O catálogo apresenta amostras fixas de sem conexão, erro de serviço,
tempo esgotado e carregamento. Os botões do catálogo são apenas visuais.

## Arquivos

- lib/view_model/feedback_view_model.dart: dados e callback.
- lib/factory/feedback_factory.dart: criação e mensagens padrão.
- lib/components/feedback/feedback_component.dart: apresentação visual.
- lib/screens/catalog/feedback_catalog.dart: amostras e propriedades.
- lib/screens/design_system_showcase.dart: acesso ao novo catálogo.

Foram reutilizados AppColors, AppTextStyles, AppSpacing e ButtonFactory.
Nenhuma dependência foi adicionada. Os indicadores de status dos bolões
continuam separados dos estados de feedback de operações.

## Uso no aplicativo

```dart
import 'factory/feedback_factory.dart';

// Use como widget no body ou dentro de uma seção da tela.
FeedbackFactory.noConnection(onRetry: () {
  // Chame aqui o método do ViewModel do aplicativo para repetir a operação.
});

FeedbackFactory.serviceError(onRetry: () {});
FeedbackFactory.timeout(onRetry: () {});
FeedbackFactory.loading();

// Textos podem ser personalizados.
FeedbackFactory.loading(
  title: 'Carregando bolões...',
  message: 'Aguarde enquanto buscamos seus bolões.',
);
```

Os imports acima consideram um arquivo diretamente em lib; ajuste o caminho
relativo conforme a localização da tela.
Sem onRetry, o botão de nova tentativa fica oculto. Loading nunca mostra
esse botão, mesmo quando criado diretamente com um callback. O componente
não detecta conexão, não chama APIs e não cronometra requisições: o ViewModel
do aplicativo escolhe qual estado exibir e fornece a ação de nova tentativa.

## Execução e validação

Na pasta que contém pubspec.yaml, execute:

```sh
flutter pub get
flutter analyze
flutter run -d chrome
```

O SDK Flutter/Dart não estava disponível no ambiente desta alteração.
Foram conferidos os imports locais, a ligação do catálogo e a integridade do ZIP;
a compilação e a validação visual precisam ser executadas com seu SDK.

Para aplicar em uma cópia existente, copie os quatro novos arquivos e
substitua lib/screens/design_system_showcase.dart. Não é necessário alterar
main.dart nem pubspec.yaml. O ZIP contém o projeto sem caches de build/IDE.
