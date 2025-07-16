import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utilis/app_routers.dart';
import '../../../../../core/utilis/constants.dart';
import '../../../../../core/utilis/shared_prefrences.dart';
import '../../../../../core/utilis/styles.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../generated/assets.dart';
import '../../../../../generated/l10n.dart';

class PageViewItemSecond extends StatelessWidget {
  const PageViewItemSecond({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          // Top image with curved bottom
          Stack(
            children: [
              ClipPath(
                clipper: BottomCurveClipper(),
                child: SizedBox(
                  height: screenHeight * 0.6,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/bgg.jpg',
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ],
          ),

          // Bottom content container
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    offset: Offset(0, -2),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    S.of(context).searchandShop,
                    style: Styles.bold23,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    S.of(context).splash2,
                    style: Styles.regular16.copyWith(color: Colors.grey[700]),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(),
                  CustomButton(
                    onPressed: () {
                      SharedPreferencesSingelton.setBool(kIsOnBoardingViewSeen, true);
                      GoRouter.of(context).pushReplacement(AppRouters.kLoginView);
                    },
                    title: S.of(context).start,
                    backgroundColor: Styles.primaryColor,
                    borderRadius: 16,
                    titleStyle: Styles.bold16.copyWith(color: Colors.white),
                    width: double.infinity,
                    height: 54,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom clipper for curved bottom of the image
class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
      size.width / 2, size.height, size.width, size.height - 50,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
