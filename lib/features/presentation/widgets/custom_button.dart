import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/core/constansts.dart';
import 'package:provider_and_database/features/presentation/providers/theme_provider.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.customWidth,
    required this.customString,
    required this.onPressed,
  });
  final double customWidth;
  final String customString;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return SizedBox(
      width: customWidth,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: themeProvider.isDark
                ? AppConstants.white
                : AppConstants.black,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          customString,
          style: TextStyle(
            fontSize: 24,
            color: themeProvider.isDark
                ? AppConstants.white
                : AppConstants.black,
          ),
        ),
      ),
    );
  }
}
