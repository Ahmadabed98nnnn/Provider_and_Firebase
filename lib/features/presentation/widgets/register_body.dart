import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/core/utils/validator_helper.dart';
import 'package:provider_and_database/features/presentation/pages/register_screen.dart';
import 'package:provider_and_database/features/presentation/providers/theme_provider.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_button.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_text.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_textformfield.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_title.dart';

class RegisterBody extends StatelessWidget {
  const RegisterBody({
    super.key,
    required this.formKey,
    required this.registerFunction,
    required this.emailController,
    required this.passwordController,
    required this.emailFocus,
    required this.passwordFocus,
    required this.emailFieldKey,
    required this.passwordFieldKey,
    required this.customConstraints,
    required this.userController,
    required this.userFocus,
    required this.userFieldKey,
  });
  final GlobalKey formKey;
  final Function() registerFunction;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController userController;
  final FocusNode emailFocus;
  final FocusNode passwordFocus;
  final FocusNode userFocus;
  final GlobalKey<FormFieldState<dynamic>> emailFieldKey;
  final GlobalKey<FormFieldState<dynamic>> passwordFieldKey;
  final GlobalKey<FormFieldState<dynamic>> userFieldKey;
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
                  customText: 'Sign Up',
                  customFontSize: 48,
                  customFontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: screenHeight * 0.2),
              CustomTextformfield(
                customController: userController,
                customFocus: userFocus,
                customFieldKey: userFieldKey,
                textType: TextInputType.emailAddress,
                customValidator: ValidatorHelper.validateUsername,
                customText: "Username",
                customFlag: false,
              ),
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
                customString: 'Register',
                onPressed: registerFunction,
              ),
              const CustomText(
                customScreen: RegisterScreen(),
                customText: "Have an Account already?",
                customButtonText: "Log In",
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
