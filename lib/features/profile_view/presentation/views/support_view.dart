import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../../../core/utilis/styles.dart';
import '../../../../core/widgets/build_app_bar.dart';
import '../../../../generated/l10n.dart';

class SupportView extends StatefulWidget {
  const SupportView({
    super.key,
  });

  @override
  State<SupportView> createState() => _SupportViewState();
}

class _SupportViewState extends State<SupportView> {
  bool themeValue = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: CustomScrollView(slivers: [
      SliverToBoxAdapter(
          child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildAppBar(context,
                        title: S.of(context).aboutus, isArrowExists: true,onPressed: (){
                          PersistentNavBarNavigator.pop(context);
                        }),
                    Text(S.of(context).us,style: Styles.regular13,)
                  ])))
    ]));
  }
}
