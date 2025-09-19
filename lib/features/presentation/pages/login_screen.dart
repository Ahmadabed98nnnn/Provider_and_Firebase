import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/features/presentation/pages/home.dart';
import 'package:provider_and_database/features/presentation/providers/auth_provider.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_container.dart';
import 'package:provider_and_database/features/presentation/widgets/login_body.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final _emailFieldKey = GlobalKey<FormFieldState>();
  final _passwordFieldKey = GlobalKey<FormFieldState>();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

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
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> loginUser(String email, String password) async {
    final auth = Provider.of<AuthenticationProvider>(context, listen: false);
    setState(() => _isLoading = true);
    try {
      await Future.delayed(const Duration(seconds: 1));
      await auth.login(email, password);
      if (auth.user != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("✅ Login successful!")));

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Home()),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("❌ Invalid credentials")));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("❌ Login failed: $e")));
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
              LoginBody(
                formKey: _formKey,
                loginFunction: () async {
                  if (_formKey.currentState!.validate()) {
                    await loginUser(
                      _emailController.text.trim(),
                      _passwordController.text.trim(),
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
