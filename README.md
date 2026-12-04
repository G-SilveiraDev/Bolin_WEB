# Bolão (flutter_bolin)

App de bolões entre amigos em Flutter/Dart, arquitetura MVVM, construído sobre o Design System Bolin.

## Executar

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

Login de demonstração: `rafael@bolao.com` / `123456`. Os outros usuários do mock (`marina@`, `lucas@`, `beatriz@`…) usam a mesma senha.

## Estrutura

```
lib/
├── main.dart                 # BolinApp + AppScope (injeção de dependência)
├── core/                     # AppException, BaseViewModel, Formatters, Validators, AppScope
├── models/                   # AppUser, Bet, Pool (factory fromJson / toJson)
├── repositories/             # Contratos abstratos + implementação em memória + MockData
├── viewmodels/               # ChangeNotifier por tela (Auth, Pools, CreatePool, PoolDetails, ClosePool)
├── views/                    # Telas + widgets/ (ViewModelBuilder, PoolCard, BetTile, PrizeCard…)
├── factory/                  # Factories do DS + RepositoryFactory, ViewModelFactory, PageFactory, AvatarFactory
├── components/ view_model/   # Design System (componentes e seus configs imutáveis)
├── theme/                    # Tokens do Design System
└── screens/                  # Catálogo do Design System (acessível pelo menu do avatar em modo debug)
```

### Fluxo MVVM

`View` → `ViewModelBuilder` → `ViewModelFactory` → `ViewModel(Repository)`.

- As Views só renderizam o estado e repassam eventos (`onChanged`, `onPressed`).
- Os ViewModels guardam o estado do formulário, validam e chamam os repositórios. Eles não importam `material.dart`.
- Os repositórios aplicam as regras de negócio, simulando o servidor.
- Para trocar o mock por uma API, implemente `AuthRepository` / `PoolRepository` e use `RepositoryFactory.custom(...)`.

## Regras de negócio

- O prêmio total é a soma das apostas. Cada usuário tem uma aposta por bolão e pode editá-la até o prazo.
- Depois do prazo, as apostas fecham. Apenas o organizador encerra o bolão, e só depois do prazo.
- O vencedor é único e recebe 100%. O encerramento é irreversível e só muda o status (não há pagamento real).
- Entrar com Google e Esqueci a senha são simulados.

## Extensões no Design System

Todas são retrocompatíveis com o catálogo:

- `InputComponent`: `labelAbove`, `errorText`, `initialValue`, alternância de visibilidade da senha e o tipo `InputType.dateTime` (`InputFactory.dateTime`).
- `ButtonComponent`: `icon`. Os métodos `ButtonFactory.primary/secondary/outlined/text` aceitam `isEnabled`, `isLoading` e `icon`.
- `SelectionComponent`: `leading` e `SelectionFactory.bet`.
- Novo componente `AvatarComponent` / `AvatarFactory`.

## Dependências

Apenas o SDK: `flutter_localizations` (SDK) para os seletores de data em pt-BR.
