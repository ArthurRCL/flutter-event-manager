import 'package:flutter/material.dart';
import '../models/user.dart';

class FormProvider extends ChangeNotifier {
  final List<User> _users = [];
  List<User> get users => _users;

  // Form Fields
  String _name = '';
  String _email = '';
  String _phone = '';
  String _cpf = '';

  void setName(String value) {
    _name = value;
    notifyListeners();
  }

  void setEmail(String value) {
    _email = value;
    notifyListeners();
  }

  void setPhone(String value) {
    _phone = value;
    notifyListeners();
  }

  void setCpf(String value) {
    _cpf = value;
    notifyListeners();
  }

  // Validations
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'O nome é obrigatório';
    }
    if (value.trim().length > 150) {
      return 'O nome deve ter no máximo 150 caracteres';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'O e-mail é obrigatório';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Insira um e-mail válido';
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'O telefone é obrigatório';
    }
    final numericPhone = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (numericPhone.length < 10 || numericPhone.length > 11) {
      return 'Insira um telefone válido com o DDD';
    }
    return null;
  }

  String? validateCpf(String? value) {
    if (value == null || value.isEmpty) {
      return 'O CPF é obrigatório';
    }
    final numericCpf = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (numericCpf.length != 11) {
      return 'O CPF deve conter 11 dígitos';
    }
    if (_isAllSameDigits(numericCpf)) return 'CPF inválido';
    
    if (!_validateCpfDigits(numericCpf)) return 'CPF inválido';

    return null;
  }

  bool _isAllSameDigits(String cpf) {
    return RegExp(r'^(\d)\1*$').hasMatch(cpf);
  }

  bool _validateCpfDigits(String cpf) {
    int sum = 0;
    for (int i = 0; i < 9; i++) {
      sum += int.parse(cpf[i]) * (10 - i);
    }
    int firstDigit = 11 - (sum % 11);
    if (firstDigit >= 10) firstDigit = 0;

    if (firstDigit != int.parse(cpf[9])) return false;

    sum = 0;
    for (int i = 0; i < 10; i++) {
      sum += int.parse(cpf[i]) * (11 - i);
    }
    int secondDigit = 11 - (sum % 11);
    if (secondDigit >= 10) secondDigit = 0;

    if (secondDigit != int.parse(cpf[10])) return false;

    return true;
  }

  void addUser() {
    final newUser = User(
      name: _name.trim(),
      email: _email.trim(),
      phone: _phone,
      cpf: _cpf,
    );
    _users.add(newUser);
    notifyListeners();
  }
}
