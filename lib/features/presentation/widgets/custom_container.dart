import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/core/constansts.dart';
import 'package:provider_and_database/features/presentation/providers/theme_provider.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key, required this.customChild});
  final Widget customChild;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: screenHeight,
          width: screenWidth,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                themeProvider.isDark
                    ? AppConstants.blackishGrey
                    : AppConstants.white,
                themeProvider.isDark
                    ? AppConstants.blackishGrey
                    : AppConstants.grey,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: customChild,
        ),
      ),
    );
  }
}
