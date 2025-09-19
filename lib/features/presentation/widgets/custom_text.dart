import 'package:flutter/material.dart';
import 'package:provider_and_database/core/constansts.dart';
import 'package:provider_and_database/features/presentation/widgets/custom_title.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.customScreen,
    required this.customText,
    required this.customButtonText,
  });
  final Widget customScreen;
  final String customText;
  final String customButtonText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomTitle(
          customText: customText,
          customFontSize: 14,
          customFontWeight: FontWeight.normal,
        ),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => customScreen),
            );
          },
          child: Text(
            customButtonText,
            style: const TextStyle(color: AppConstants.blue),
          ),
        ),
      ],
    );
  }
}
