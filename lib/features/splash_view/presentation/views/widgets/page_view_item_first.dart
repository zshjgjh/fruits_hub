import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utilis/styles.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../generated/assets.dart';
import '../../../../../generated/l10n.dart';

class PageViewItemFirst extends StatelessWidget {
  const PageViewItemFirst({
    super.key,
    required this.onNextPage,
  });

  final VoidCallback onNextPage;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          // Top image with custom curve
          Stack(
            children: [
              ClipPath(
                clipper: BottomCurveClipper(),
                child: SizedBox(
                  height: screenHeight * 0.6,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/bg.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: GestureDetector(
                  onTap: onNextPage,
                  child: Text(
                    S.of(context).skip,
                    style: Styles.semiBold13,
                  ),
                ),
              ),
            ],
          ),

          // White container with text + button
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    S.of(context).splash1,
                    style: Styles.regular16.copyWith(color: Colors.grey[600]),
                  ),
                  const Spacer(),
                  CustomButton(
                    onPressed: onNextPage,
                    title: S.of(context).next,
                    backgroundColor: Styles.primaryColor,
                    borderRadius: 16,
                    titleStyle: Styles.bold16.copyWith(color: Color(0xFFFFFFFF)),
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

// Custom clipper for curved image bottom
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
