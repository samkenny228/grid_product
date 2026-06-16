import 'package:flutter/material.dart';
import 'package:grid_produt_page/common/custom_shapes/containers/rounded_container.dart';
import 'package:grid_produt_page/common/widgets/images/t_rounded_image.dart';
import 'package:grid_produt_page/utils/contants/size.dart';
import 'package:grid_produt_page/utils/helpers/helper_function.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/contants/colors.dart';
import '../../../../utils/contants/image_strings.dart';
import '../../../styles/shadows.dart';
import '../../icons/t_circular_icon.dart';
import '../../texts/product_price_text.dart';
import '../../texts/product_title_text.dart';

  class TProductCardVertical extends StatelessWidget {
  const TProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunction.isDarkMode(context);

    /// container with side paddings, color, edges, radius, and shadow.
    return GestureDetector(
      onTap: (){},
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [TShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
          color: dark ? TColors.darkGrey : TColors.white,
        ),
        child: Column(
          children: [
            /// Thumbnail, WishList Button, Discount tag
            TRoundedContainer(
              height: 180,
              padding: const EdgeInsets.all(TSizes.sm / 2),
              backgroundColor: dark ? TColors.dark : TColors.light,
              child: Stack(
                children: [
                  /// thumbnail image
                  TRoundedImage(imageUrl: TImages.productImage1, applyImageRadius: true,),
      
                  /// sale tag
                  Positioned(
                    top: 12,
                    child: TRoundedContainer(
                      radius: TSizes.sm,
                      backgroundColor: TColors.secondary.withOpacity(0.8),
                      padding: EdgeInsets.symmetric(horizontal: TSizes.sm, vertical: TSizes.xs,),
                      child: Text('24%', style: Theme.of(context).textTheme.labelLarge!.apply(color: TColors.black),),
                    ),
                  ),
      
                  /// favourite icon button
                  Positioned(
                    top: 0,
                      right: 0,
                      child: const TCircularIcon(icon: Iconsax.heart5, color: Colors.red,))
                ],
              ),
            ),
      
            const  SizedBox(height: TSizes.spaceBtwItems / 2,),
      
            /// Details
      Padding(
      padding: const EdgeInsetsGeometry.only(left: TSizes.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
      children: [
            TProductTitleText(title: 'Atlanda lux watch wears', smallSize: true,),
        SizedBox(height: TSizes.spaceBtwItems / 6),
        Row(
          children: [
            Text('Atlanda', overflow: TextOverflow.ellipsis, maxLines: 1, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(width: TSizes.xs,),
            const Icon(Iconsax.verify5, color: TColors.primary, size: TSizes.iconXs),
          ],
        ),
      
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// price
            TProductPriceText(price: '35.0',),
      
            Container(
              decoration: const BoxDecoration(
                color: TColors.dark,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(TSizes.cardRadiusMd),
                  bottomRight: Radius.circular(TSizes.productImageRadius),
                ) 
              ),
              child: SizedBox(
                  width: TSizes.iconLg * 1.2,
                  height: TSizes.iconLg * 1.2,
                  child: Center(child: Icon(Iconsax.add, color: TColors.white,))),
            )
          ],
        )
      ],
      ),
      ),
      
          ],
        ),
      ),
    );
  }
}


