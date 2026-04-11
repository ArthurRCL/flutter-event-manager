import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import '../widgets/app_form_field.dart';
import '../widgets/submit_button.dart';
import '../core/constants/spacing.dart';
import 'dashboard_view.dart';
import 'registration_page.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _emailController = TextEditingController(text: 'admin@indieevents.com');
  final _passwordController = TextEditingController(text: 'admin');
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    // Qualquer campo preenchido serve — sem validação rígida de credenciais
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      try {
        await context.read<AuthController>().login(
              _emailController.text,
              _passwordController.text,
            );
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const DashboardView()),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erro ao entrar: $e',
                  style: const TextStyle(color: Colors.white)),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(Spacing.large.value),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.electric_bolt,
                    size: 80,
                    color: Theme.of(context).primaryColor,
                  ),
                  SizedBox(height: Spacing.large.value),
                  const Text(
                    'ALT-EVENTS',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                      color: Color(0xFFFF00FF),
                    ),
                  ),
                  SizedBox(height: Spacing.large.value),
                  AppFormField(
                    controller: _emailController,
                    label: 'E-mail ou usuário',
                    icon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                    // Aceita qualquer valor não-vazio
                    validator: (val) =>
                        val == null || val.trim().isEmpty ? 'Preencha este campo' : null,
                  ),
                  SizedBox(height: Spacing.mid.value),
                  AppFormField(
                    controller: _passwordController,
                    label: 'Senha',
                    icon: Icons.lock,
                    obscureText: true,
                    // Aceita qualquer senha não-vazia
                    validator: (val) =>
                        val == null || val.isEmpty ? 'Preencha este campo' : null,
                  ),
                  SizedBox(height: Spacing.large.value),
                  _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : SubmitButton(
                          onTap: _login,
                          label: 'ENTRAR',
                        ),
                  SizedBox(height: Spacing.mid.value),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RegistrationPage()),
                      );
                    },
                    child: const Text(
                      'Não possui conta? Cadastre-se',
                      style: TextStyle(color: Color(0xFF00FFFF)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
