import 'package:flutter/material.dart';
import 'package:grid_produt_page/features/authentication/controllers/onboarding_controller.dart';
import '../../../../../utils/contants/size.dart';
import '../../../../../utils/device/device_utility.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: TDeviceUtils.getAppBarHeight(),
      right: TSizes.defaultSpace,
      child: TextButton(
        onPressed: () => OnBoardingController.instance.skipPage(),
        child: const Text(
            'Skip',
        ),
      ),
    );
  }
}
