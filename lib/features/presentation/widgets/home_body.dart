import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/features/presentation/pages/change_username.dart';
import 'package:provider_and_database/features/presentation/pages/login_screen.dart';
import 'package:provider_and_database/features/presentation/providers/theme_provider.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_button.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_title.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({
    super.key,
    required this.customConstraints,
    required this.customText,
    required this.deleteFunction,
  });
  final double customConstraints;
  final String customText;
  final Function() deleteFunction;
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: customConstraints),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomTitle(
              customText: customText,
              customFontSize: 32,
              customFontWeight: FontWeight.bold,
            ),
            SizedBox(height: screenHeight * 0.3),
            CustomButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ChangeUsername(),
                  ),
                );
              },
              customWidth: screenWidth * 0.6,
              customString: 'Change Username',
            ),
            CustomButton(
              onPressed: () {
                context.read<ThemeProvider>().onDark();
              },
              customWidth: screenWidth * 0.6,
              customString: 'Change Theme',
            ),
            CustomButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              customWidth: screenWidth * 0.6,
              customString: 'Log Out',
            ),
            CustomButton(
              onPressed: deleteFunction,
              customWidth: screenWidth * 0.6,
              customString: 'Delete Account',
            ),
          ],
        ),
      ),
    );
  }
}
