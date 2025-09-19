import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/features/presentation/pages/login_screen.dart';
import 'package:provider_and_database/features/presentation/providers/auth_provider.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_container.dart';
import 'package:provider_and_database/features/presentation/widgets/register_body.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  final FocusNode _userFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final _userFieldKey = GlobalKey<FormFieldState>();
  final _emailFieldKey = GlobalKey<FormFieldState>();
  final _passwordFieldKey = GlobalKey<FormFieldState>();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _userFocus.addListener(() {
      if (!_userFocus.hasFocus) {
        _userFieldKey.currentState!.validate();
      }
    });

    _emailFocus.addListener(() {
      if (!_emailFocus.hasFocus) {
        _emailFieldKey.currentState!.validate();
      }
    });

    _passwordFocus.addListener(() {
      if (!_passwordFocus.hasFocus) {
        _passwordFieldKey.currentState!.validate();
      }
    });
  }

  @override
  void dispose() {
    _userFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _userController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> registerUser(
    String email,
    String password,
    String username,
  ) async {
    final auth = Provider.of<AuthenticationProvider>(context, listen: false);

    setState(() => _isLoading = true);

    try {
      await Future.delayed(const Duration(seconds: 1));
      await auth.register(email, password, username);

      if (auth.user != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("✅ Registration successful! Please login."),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("❌ Registration failed. Try another email."),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("❌ Error: $e")));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      customChild: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              RegisterBody(
                formKey: _formKey,
                registerFunction: () async {
                  if (_formKey.currentState!.validate()) {
                    await registerUser(
                      _emailController.text.trim(),
                      _passwordController.text.trim(),
                      _userController.text.trim(),
                    );
                  }
                },
                emailController: _emailController,
                passwordController: _passwordController,
                emailFocus: _emailFocus,
                passwordFocus: _passwordFocus,
                emailFieldKey: _emailFieldKey,
                passwordFieldKey: _passwordFieldKey,
                customConstraints: constraints.maxHeight,
                userController: _userController,
                userFocus: _userFocus,
                userFieldKey: _userFieldKey,
              ),
              if (_isLoading)
                Container(
                  color: const Color.fromARGB(135, 0, 0, 0),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          );
        },
      ),
    );
  }
}
