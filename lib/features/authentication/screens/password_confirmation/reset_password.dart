import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:grid_produt_page/utils/contants/image_strings.dart';

import '../../../../utils/contants/size.dart';
import '../../../../utils/contants/text_strings.dart';
import '../../../../utils/helpers/helper_function.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => Get.back(), icon: const Icon(CupertinoIcons.clear))
        ],
      ),
      body: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          children: [
            /// image
            Image(image: AssetImage(TImages.deliverableEmailIllustration),
              width: THelperFunction.screenWidth() * 0.6,
            ),

            /// Tiele & SubTittle
            Text(TTexts.changeYourPasswordTitle, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center,),
            const SizedBox(height: TSizes.spaceBtwItems,),
            Text(TTexts.changeYourPasswordSubTitle, style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),
            const SizedBox(height: TSizes.spaceBtwSection,),

            /// Buttons
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: (){}, child: Text(TTexts.done)),),
            
            const SizedBox(height: TSizes.spaceBtwItems,),
            SizedBox(width: double.infinity, 
            child: TextButton(onPressed: (){}, child: Text(TTexts.resendEmail)),
            )
          ],
        ),
      ),
    );
  }
}
