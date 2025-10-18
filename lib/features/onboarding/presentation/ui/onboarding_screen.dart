import 'package:flutter/material.dart';
import '../../../../core/helpers/spacing.dart';
import 'widgets/get_started_button.dart';
import 'widgets/logo_and_title.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [LogoAndTitle(), verticalSpace(61), GetStartedButton()],
        ),
      ),
    );
  }
}
