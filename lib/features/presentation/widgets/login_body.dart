import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/core/utils/validator_helper.dart';
import 'package:provider_and_database/features/presentation/pages/register_screen.dart';
import 'package:provider_and_database/features/presentation/providers/theme_provider.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_button.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_text.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_textformfield.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_title.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({
    super.key,
    required this.formKey,
    required this.loginFunction,
    required this.emailController,
    required this.passwordController,
    required this.emailFocus,
    required this.passwordFocus,
    required this.emailFieldKey,
    required this.passwordFieldKey,
    required this.customConstraints
  });
  final GlobalKey formKey;
  final Function() loginFunction;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final FocusNode emailFocus;
  final FocusNode passwordFocus;
  final GlobalKey<FormFieldState<dynamic>> emailFieldKey;
  final GlobalKey<FormFieldState<dynamic>> passwordFieldKey;
  final double customConstraints;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: customConstraints),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.1),
              const Center(
                child: CustomTitle(
                  customText: 'Login',
                  customFontSize: 48,
                  customFontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: screenHeight * 0.2),
              CustomTextformfield(
                customController: emailController,
                customFocus: emailFocus,
                customFieldKey: emailFieldKey,
                textType: TextInputType.emailAddress,
                customValidator: ValidatorHelper.validateEmail,
                customText: "Email",
                customFlag: false,
              ),
              CustomTextformfield(
                customFlag: true,
                customController: passwordController,
                customFocus: passwordFocus,
                customFieldKey: passwordFieldKey,
                textType: TextInputType.emailAddress,
                customValidator: ValidatorHelper.validatePassword,
                customText: "Password",
              ),
              CustomButton(
                customWidth: screenWidth * 0.4,
                customString: 'Sign in',
                onPressed: loginFunction,
              ),
              const CustomText(
                customScreen: RegisterScreen(),
                customText: "Dont have an Account?",
                customButtonText: "Sign Up",
              ),
              SizedBox(height: screenHeight * 0.2),
              CustomButton(
                onPressed: () {
                  context.read<ThemeProvider>().onDark();
                },
                customWidth: screenWidth * 0.6,
                customString: 'Change Theme',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
