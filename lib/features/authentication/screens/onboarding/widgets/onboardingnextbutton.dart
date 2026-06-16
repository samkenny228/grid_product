import 'package:flutter/material.dart';
import 'package:grid_produt_page/features/authentication/controllers/onboarding_controller.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/contants/colors.dart';
import '../../../../../utils/contants/size.dart';
import '../../../../../utils/device/device_utility.dart';
import '../../../../../utils/helpers/helper_function.dart';


class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunction.isDarkMode(context);
    return Positioned(
        right: TSizes.defaultSpace,
        bottom: TDeviceUtils.getBottomNavigationBarHeight(),
        child: ElevatedButton(
          onPressed: () => OnBoardingController.instance.nextPage(),
          style: ElevatedButton.styleFrom(
              shape: const CircleBorder(),
              backgroundColor: dark ? TColors.primary : TColors.dark
          ),
          child: Icon(Iconsax.arrow_right_3),
        )
    );
  }
}
