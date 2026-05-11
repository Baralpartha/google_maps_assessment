import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(
            color: AppColors.primary,
          ),
          SizedBox(height: 18),
          Text(
            'Finding your current location...',
            style: TextStyle(
              fontSize: 15,
              color: AppColors.greyText,
            ),
          ),
        ],
      ),
    );
  }
}