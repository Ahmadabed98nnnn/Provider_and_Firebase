import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/core/constansts.dart';
import 'package:provider_and_database/features/presentation/providers/theme_provider.dart';

class CustomTitle extends StatelessWidget {
  const CustomTitle({
    super.key,
    required this.customText,
    required this.customFontSize,
    required this.customFontWeight,
  });
  final String customText;
  final double customFontSize;
  final FontWeight customFontWeight;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Text(
      customText,
      style: TextStyle(
        fontSize: customFontSize,
        fontWeight: customFontWeight,
        color: themeProvider.isDark ? AppConstants.white : AppConstants.black,
      ),
    );
  }
}
