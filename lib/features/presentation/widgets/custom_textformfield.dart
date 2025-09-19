import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/core/constansts.dart';
import 'package:provider_and_database/features/presentation/providers/theme_provider.dart';

class CustomTextformfield extends StatelessWidget {
  const CustomTextformfield({
    super.key,
    required this.customController,
    required this.customFocus,
    required this.customFieldKey,
    required this.textType,
    required this.customValidator,
    required this.customText,
    required this.customFlag,
  });
  final TextEditingController customController;
  final FocusNode customFocus;
  final GlobalKey<FormFieldState> customFieldKey;
  final TextInputType textType;
  final String? Function(String?) customValidator;
  final String customText;
  final bool customFlag;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
      child: TextFormField(
        focusNode: customFocus,
        key: customFieldKey,
        controller: customController,
        style: TextStyle(
          color: themeProvider.isDark ? AppConstants.white : AppConstants.black,
        ),
        obscureText: customFlag,
        decoration: InputDecoration(
          labelText: customText,
          labelStyle: TextStyle(
            color: themeProvider.isDark
                ? AppConstants.white
                : AppConstants.black,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.never,
          helperText: "",
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: themeProvider.isDark
                  ? AppConstants.white
                  : AppConstants.black,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppConstants.blue, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppConstants.red, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppConstants.red, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        keyboardType: textType,
        validator: customValidator,
      ),
    );
  }
}
