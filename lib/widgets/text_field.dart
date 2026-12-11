import 'package:flutter/material.dart';

enum InputFieldType { name, email, password, confirmPassword }

class CustomTextFormField extends StatefulWidget {
  final InputFieldType inputType;
  final String hintText;
  final TextEditingController controller;

  final TextEditingController? passwordController;

  final TextInputAction textInputAction;

  final VoidCallback? onSubmitted;

  const CustomTextFormField({
    super.key,
    required this.inputType,
    required this.hintText,
    required this.controller,
    this.passwordController,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _hidePassword = true;

  bool get _isPassword =>
      widget.inputType == InputFieldType.password ||
      widget.inputType == InputFieldType.confirmPassword;

  String? _validator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Поле не может быть пустым';
    }

    switch (widget.inputType) {
      case InputFieldType.name:
        // только буквы (латиница и кириллица) и пробелы
        final reg = RegExp(r'^[A-Za-zА-Яа-яЁё\s]+$');
        if (!reg.hasMatch(value)) {
          return 'Имя должно содержать только буквы и пробелы';
        }
      case InputFieldType.email:
        // текст до @, текст после @, точка в домене
        final reg = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
        if (!reg.hasMatch(value)) {
          return 'Введите корректный email, например example@mail.ru';
        }
      case InputFieldType.password:
        // не менее 6 символов, хотя бы одна буква, одна цифра и один из особый знак
        final reg = RegExp(
          r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[+_\-])[A-Za-z\d+_\-]{6,}$',
        );
        if (!reg.hasMatch(value)) {
          return 'Не менее 6 символов: латинские буквы, цифры '
              'и хотя бы один символ + _ -';
        }
      case InputFieldType.confirmPassword:
        if (value != widget.passwordController?.text) {
          return 'Пароли не совпадают';
        }
    }
    return null;
  }

  Icon get _prefixIcon => switch (widget.inputType) {
        InputFieldType.name => const Icon(Icons.person_outline),
        InputFieldType.email => const Icon(Icons.mail_outline),
        InputFieldType.password ||
        InputFieldType.confirmPassword =>
          const Icon(Icons.security),
      };

  TextInputType get _keyboardType => switch (widget.inputType) {
        InputFieldType.name => TextInputType.name,
        InputFieldType.email => TextInputType.emailAddress,
        InputFieldType.password ||
        InputFieldType.confirmPassword =>
          TextInputType.visiblePassword,
      };

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderSide: BorderSide(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(14),
      );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return TextFormField(
      controller: widget.controller,
      obscureText: _isPassword && _hidePassword,
      keyboardType: _keyboardType,
      textInputAction: widget.textInputAction,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onEditingComplete: () {
        if (widget.textInputAction == TextInputAction.next) {
          FocusScope.of(context).nextFocus();
        } else {
          widget.onSubmitted?.call();
        }
      },
      style: TextStyle(color: colorScheme.onSurface, fontSize: 15),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        prefixIcon: _prefixIcon,
        prefixIconColor: colorScheme.onSurface,
        suffixIcon: _isPassword
            ? ExcludeFocus(
                child: IconButton(
                  icon: Icon(
                    _hidePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  color: Colors.grey,
                  onPressed: () {
                    setState(() => _hidePassword = !_hidePassword);
                  },
                ),
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        errorMaxLines: 2,
        enabledBorder: _border(colorScheme.outline),
        focusedBorder: _border(colorScheme.primary),
        errorBorder: _border(Colors.red),
        focusedErrorBorder: _border(Colors.red),
      ),
      validator: _validator,
    );
  }
}
