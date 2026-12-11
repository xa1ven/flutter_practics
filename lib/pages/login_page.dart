import 'package:flutter/material.dart';

import '../routes.dart';
import '../theme/theme_toggle_action.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Вход выполнен: ${_emailController.text}')),
      );
      Navigator.pushReplacementNamed(context, Routes.home);
    }
  }

  void _forgotPassword() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Восстановление пароля пока недоступно')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вход'),
        actions: const [
          ThemeToggleAction(),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Добро пожаловать!\n'
                        'Войдите в свой аккаунт\n'
                        'Или создайте новый',
                        style: TextStyle(fontSize: 20, height: 1.3),
                      ),
                      const SizedBox(height: 40),
                      CustomTextFormField(
                        inputType: InputFieldType.email,
                        hintText: 'Email',
                        controller: _emailController,
                      ),
                      const SizedBox(height: 16),
                      CustomTextFormField(
                        inputType: InputFieldType.password,
                        hintText: 'Пароль',
                        controller: _passwordController,
                        textInputAction: TextInputAction.done,
                        onSubmitted: _submit,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: _forgotPassword,
                          style: TextButton.styleFrom(
                            foregroundColor: onSurface,
                          ),
                          child: const Text(
                            'Забыли пароль?',
                            style: TextStyle(fontSize: 13),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: PrimaryButton(text: 'Войти', onPressed: _submit),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Ссылка на регистрацию
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Нет аккаунта? '),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, Routes.register),
                    child: const Text(
                      'Зарегистрируйтесь',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
