import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grid_produt_page/common/styles/spacing_styles.dart';
import 'package:grid_produt_page/features/authentication/screens/login/widgets/login_form.dart';
import 'package:grid_produt_page/features/authentication/screens/login/widgets/login_header.dart';
import 'package:grid_produt_page/utils/contants/text_strings.dart';
import 'package:grid_produt_page/utils/helpers/helper_function.dart';
import '../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../common/widgets/login_signup/social_buttons.dart';
import '../../../../utils/contants/size.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunction.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
            padding: TSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [

              /// logo, title & sub-title
              TLoginHeader(dark: dark),

              /// form
              TLoginForm(),

              /// divider
              TFormDivider(dividerText: TTexts.orSignInWith.capitalize!,),

              const SizedBox(height: TSizes.spaceBtwSection,),

              /// footer
              TSocialButtons()
            ],
          ),
        ),
      ),
    );
  }
}







