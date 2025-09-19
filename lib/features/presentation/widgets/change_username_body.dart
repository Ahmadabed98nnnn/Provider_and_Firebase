import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/features/presentation/pages/home.dart';
import 'package:provider_and_database/features/presentation/providers/theme_provider.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_button.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_textformfield.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_title.dart';

class ChangeUsernameBody extends StatelessWidget {
  const ChangeUsernameBody({
    super.key,
    required this.formKey,
    required this.userController,
    required this.userFocus,
    required this.userFieldKey,
    required this.updateUsername,
  });
  final GlobalKey formKey;
  final TextEditingController userController;
  final FocusNode userFocus;
  final GlobalKey<FormFieldState<dynamic>> userFieldKey;
  final Function() updateUsername;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: screenHeight * 0.15),
            const CustomTitle(
              customText: 'Change Username',
              customFontSize: 40,
              customFontWeight: FontWeight.bold,
            ),
            SizedBox(height: screenHeight * 0.15),
            CustomTextformfield(
              customFlag: false,
              customController: userController,
              customFocus: userFocus,
              customFieldKey: userFieldKey,
              textType: TextInputType.emailAddress,
              customValidator: (value) {
                if (value == null || value.isEmpty) {
                  return "Username is required";
                } else {
                  return null;
                }
              },
              customText: "Username",
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  customWidth: screenWidth * 0.4,
                  customString: 'Confirm',
                  onPressed: updateUsername,
                ),
                SizedBox(width: screenHeight * 0.02),
                CustomButton(
                  customWidth: screenWidth * 0.4,
                  customString: 'Cancel',
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const Home()),
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.4),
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
    );
  }
}
