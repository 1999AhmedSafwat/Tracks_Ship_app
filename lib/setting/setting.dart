import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class setting extends StatelessWidget {
  const setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [Center(child: Text("Setting",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 50),).tr(),)],),
    );
  }
}
