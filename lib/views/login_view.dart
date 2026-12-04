import 'package:flutter/material.dart';

import '../factory/button_factory.dart';
import '../factory/input_factory.dart';
import '../factory/page_factory.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../viewmodels/auth_view_model.dart';
import 'widgets/common_widgets.dart';
import 'widgets/view_model_builder.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  Future<void> _signIn(BuildContext context, AuthViewModel vm) async {
    FocusScope.of(context).unfocus();
    final ok = await vm.signIn();
    if (ok && context.mounted) PageFactory.toPools(context);
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AuthViewModel>(
      create: (factory) => factory.auth(),
      builder: (context, vm) => Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenHorizontal,
              vertical: AppSpacing.screenVertical,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _Logo(),
                const SizedBox(height: AppSpacing.xSmall),
                const Text('Seu palpite. Sua torcida.',
                    style: AppTextStyles.bodySmall),
                const SizedBox(height: AppSpacing.huge),
                const Text('Bem-vindo de volta',
                    style: AppTextStyles.headingMedium),
                const SizedBox(height: AppSpacing.xSmall),
                const Text(
                  'Entre para acompanhar seus bolões.',
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: AppSpacing.large),
                InputFactory.email(
                  label: 'E-mail',
                  hint: 'voce@exemplo.com',
                  labelAbove: true,
                  onChanged: vm.setEmail,
                  errorText: vm.emailError,
                  isEnabled: !vm.isSubmitting,
                ),
                const SizedBox(height: AppSpacing.componentGap),
                InputFactory.password(
                  label: 'Senha',
                  hint: 'Digite sua senha',
                  labelAbove: true,
                  onChanged: vm.setPassword,
                  errorText: vm.passwordError,
                  isEnabled: !vm.isSubmitting,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: ButtonFactory.text(
                    text: 'Esqueceu a senha?',
                    onPressed: vm.isSubmitting
                        ? null
                        : () => PageFactory.toForgotPassword(context),
                  ),
                ),
                FormErrorText(vm.formError),
                const SizedBox(height: AppSpacing.medium),
                ButtonFactory.primary(
                  text: 'Entrar',
                  isLoading: vm.isSubmitting,
                  onPressed: () => _signIn(context, vm),
                ),
                const SizedBox(height: AppSpacing.regular),
                const _OrDivider(),
                const SizedBox(height: AppSpacing.regular),
                ButtonFactory.secondary(
                  text: 'Entrar com Google',
                  icon: Icons.g_mobiledata,
                  isEnabled: !vm.isSubmitting,
                  onPressed: vm.signInWithGoogle,
                ),
                const SizedBox(height: AppSpacing.xxLarge),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Novo no bolão?',
                        style: AppTextStyles.bodySmall),
                    ButtonFactory.text(
                      text: 'Criar conta',
                      onPressed: vm.isSubmitting
                          ? null
                          : () => PageFactory.toRegister(context),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: 'bolão',
        style: AppTextStyles.headingLarge,
        children: [
          TextSpan(
            text: '.',
            style: AppTextStyles.headingLarge.copyWith(
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.medium),
          child: Text('ou', style: AppTextStyles.caption),
        ),
        Expanded(child: Divider()),
      ],
    );
  }
}
