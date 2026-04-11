import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../widgets/app_form_field.dart';
import '../widgets/submit_button.dart';
import '../widgets/user_list_view.dart';
import '../core/constants/spacing.dart';
import '../controllers/form_provider.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cpfController = TextEditingController();

  final _phoneMask = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {"#": RegExp(r'[0-9]')},
  );

  final _cpfMask = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {"#": RegExp(r'[0-9]')},
  );

  @override
  void initState() {
    super.initState();
    // Add listeners after first build to ensure provider context is available securely.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<FormProvider>();
      
      _nameController.addListener(() => provider.setName(_nameController.text));
      _emailController.addListener(() => provider.setEmail(_emailController.text));
      _phoneController.addListener(() => provider.setPhone(_phoneController.text));
      _cpfController.addListener(() => provider.setCpf(_cpfController.text));
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _cpfController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<FormProvider>().addUser();
      
      // Clear form
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _cpfController.clear();
      _phoneMask.clear();
      _cpfMask.clear();
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuário cadastrado com sucesso!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FormProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro', style: TextStyle(color: Color(0xFF00FFFF), fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFFFF00FF)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Spacing.large.value),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Novo Cadastro',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: Spacing.mid.value),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  AppFormField(
                    controller: _nameController,
                    label: 'Nome Completo',
                    icon: Icons.person,
                    validator: provider.validateName,
                  ),
                  SizedBox(height: Spacing.mid.value),
                  AppFormField(
                    controller: _emailController,
                    label: 'E-mail',
                    icon: Icons.email,
                    validator: provider.validateEmail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: Spacing.mid.value),
                  AppFormField(
                    controller: _phoneController,
                    label: 'Telefone',
                    icon: Icons.phone,
                    validator: provider.validatePhone,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [_phoneMask],
                  ),
                  SizedBox(height: Spacing.mid.value),
                  AppFormField(
                    controller: _cpfController,
                    label: 'CPF',
                    icon: Icons.badge,
                    validator: provider.validateCpf,
                    keyboardType: TextInputType.number,
                    inputFormatters: [_cpfMask],
                  ),
                  SizedBox(height: Spacing.large.value),
                  SubmitButton(
                    onTap: _submitForm,
                    label: 'CADASTRAR',
                  ),
                ],
              ),
            ),
            SizedBox(height: Spacing.large.value),
            const Divider(),
            SizedBox(height: Spacing.mid.value),
            const Text(
              'Usuários Cadastrados',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: Spacing.mid.value),
            const UserListView(),
          ],
        ),
      ),
    );
  }
}
