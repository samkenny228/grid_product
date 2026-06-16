import 'package:flutter/material.dart';
import 'package:grid_produt_page/features/shop/screens/home/widget/home_appbar.dart';
import 'package:grid_produt_page/features/shop/screens/home/widget/home_categories.dart';
import 'package:grid_produt_page/features/shop/screens/home/widget/promo_slider.dart';
import 'package:grid_produt_page/utils/contants/image_strings.dart';
import '../../../../common/custom_shapes/containers/primary_header_container.dart';
import '../../../../common/custom_shapes/containers/search_container.dart';
import '../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../common/widgets/products/product_card/product_card_vertical.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utils/contants/size.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///  Header
            const TPrimaryHeaderContainer(
                child: Column(
                  children: [
                    /// -- Appbar
                     THomeAppBar(),

                    /// searchbar
                    TSearchContainer(text: 'Search in Store',),

                    /// category tutorial
                    Padding(padding: EdgeInsets.only(left: TSizes.defaultSpace),
                      child:  Column(
                        children: [
                          TSectionHeading(title: 'Popular Categories',  showActionButton: false, textColor: Colors.white,),
                          SizedBox(height: TSizes.spaceBtwItems,),

                          /// Categories
                          THomeCategories(),
                        ],
                      ),
                    )
                  ],
                ),
              ),

            ///body
            /// promo slider
            Padding(
              padding: const EdgeInsets.all(TSizes.spaceBtwItems),
              child: Column(
                children: [
                  const TPromoSlider(banners: [TImages.promoBanner1, TImages.promoBanner2, TImages.promoBanner3,],),
                  const SizedBox(height: TSizes.spaceBtwItems,),
                  /// popular product
                  TGridLayout(itemCount: 4, itemBuilder: (_ ,index) => TProductCardVertical(),),
                ],
              ),
            ),


          ],
        ),
      ),
    );
  }
}



