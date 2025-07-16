import 'package:flutter/material.dart';

import '../../../../../core/utilis/styles.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../generated/assets.dart';
import '../../../../../generated/l10n.dart';

class AdItem extends StatelessWidget {
  const AdItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        alignment: Alignment.topRight,
        children: [
          /// Wrap the image in ClipRRect to apply the border radius
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/offers.jpg',
              fit: BoxFit.fill,
              height: 170,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: 20, // This will give an error; see note below
              children: [
                Text(
                  S.of(context).discount,
                  style: Styles.bold19.copyWith(color: Colors.white),
                ),
                CustomButton(
                  onPressed: () {},
                  width: 116,
                  height: 50,
                  title: S.of(context).shopnow,
                  backgroundColor: Colors.white,
                  borderRadius: 4,
                  titleStyle: Styles.bold13,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
