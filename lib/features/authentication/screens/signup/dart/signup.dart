import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grid_produt_page/common/widgets/login_signup/social_buttons.dart';
import 'package:grid_produt_page/features/authentication/screens/signup/dart/widget/signup_form.dart';
import 'package:grid_produt_page/utils/contants/colors.dart';
import 'package:grid_produt_page/utils/contants/size.dart';
import 'package:grid_produt_page/utils/helpers/helper_function.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../../utils/contants/text_strings.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              Text(TTexts.signupTitle, style: Theme.of(context).textTheme.headlineMedium,),
              const SizedBox(height: TSizes.spaceBtwSection,),

              /// Form
              TSignupForm(),
              const SizedBox(height: TSizes.spaceBtwSection,),

              ///divider
              TFormDivider(dividerText: TTexts.orSignUpWith.capitalize!),
              const SizedBox(height: TSizes.spaceBtwItems,),

              /// Social Button
              TSocialButtons()
            ],
          ),
        ),
      ),
    );
  }
}


