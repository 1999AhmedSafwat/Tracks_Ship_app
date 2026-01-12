import 'package:flutter/material.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( body: Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [Center(child: Text("Menu",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 50),))],),
    );
  }
}
