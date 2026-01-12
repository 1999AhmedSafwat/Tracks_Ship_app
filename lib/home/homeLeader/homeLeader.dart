import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:restart_app/restart_app.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:architecture/home/homeLeader/shipping_history_item.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../api/apiView.dart';
import '../../details/details.dart';
import '../../menu/menu.dart';
import '../../notification/notification.dart';
import '../../setting/setting.dart';
import '../../utils/images.dart';



class HomeLeaderView extends StatefulWidget {




  const HomeLeaderView({super.key, });

  @override
  State<HomeLeaderView> createState() => _HomeLeaderViewState();
}

class _HomeLeaderViewState extends State<HomeLeaderView> {

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 40,
                ),
                GestureDetector(onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => setting(),));
                },
                  child: Row(
                    children: [
                      Container(
                        height: 36,
                        width: 36,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Image.asset("assets/images/Setting.png"),
                      ),
                      SizedBox(
                        width: 18,
                      ),
                      Text(
                        "setting".tr(),
                        style:
                            TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 18,
                ),
                GestureDetector(onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsView(),));
                },
                  child: Row(
                    children: [
                      Container(
                        height: 36,
                        width: 36,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Image.asset("assets/images/iconcar.png"),
                      ),
                      SizedBox(
                        width: 18,
                      ),
                      Text(
                        "Details".tr(),
                        style:
                        TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 18,
                ),
                GestureDetector(onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationView(),));
                },
                  child: Row(
                    children: [
                      Container(
                        height: 36,
                        width: 36,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Image.asset("assets/images/notification.png"),
                      ),
                      SizedBox(
                        width: 18,
                      ),
                      Text(
                        "Notification".tr(),
                        style:
                            TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                      )
                    ],
                  ),
                ),SizedBox(height: 18,),
                Row(
                  children: [
                    Container(
                      height: 36,
                      width: 36,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: Image.asset("assets/images/ball.png"),
                    ),
                    SizedBox(
                      width: 18,
                    ),





                    Text(
                      "Language",
                      style:
                      TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                    ).tr(),
                    SizedBox(width: 33,),
                    GestureDetector(onTap:(){
                      context.setLocale(Locale("en"));
                      Restart.restartApp();
                      } ,
                        child: Text("English",)),

SizedBox(width: 20,),
                    GestureDetector(onTap:(){
                      context.setLocale(Locale("ar"));
                      Restart.restartApp();
                    } ,
                        child: Text("arabic",).tr()),
















                  ],
                ),

               SizedBox(height: 15,),



                Row(
                  children: [
                    Container(
                      height: 36,
                      width: 36,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: Image.asset("assets/images/Vector (2).png"),
                    ),
                    SizedBox(
                      width: 18,
                    ),
                    Text(
                      "Dark Mode",
                      style:
                      TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                    ).tr(),SizedBox(width: 55,),

                    ValueListenableBuilder<AdaptiveThemeMode>(
                      valueListenable: AdaptiveTheme.of(context).modeChangeNotifier,
                      builder: (context, mode, _) {
                        final isDark = mode == AdaptiveThemeMode.dark;

                        return Switch(
                          value: isDark,
                          onChanged: (value) {
                            if (value) {
                              AdaptiveTheme.of(context).setDark();
                            } else {
                              AdaptiveTheme.of(context).setLight();
                            }
                          },
                          activeTrackColor: Colors.green,
                          inactiveTrackColor: Color(0xff2490A9),
                          activeColor: Colors.white,
                          inactiveThumbColor: Colors.white,
                        );
                      },
                    ),
                  ],
                ),






               SizedBox(height: 250,),
                GestureDetector( onTap: () {
          if (Platform.isAndroid) {
          SystemNavigator.pop();
          } else if (Platform.isIOS) {
          exit(0);
          }
          },
                  child: Container(
                    height: 50,
                    width: 150,
                    decoration: BoxDecoration(
                        color: Color(0xffFEE9E5),
                        borderRadius: BorderRadius.circular(16)),child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              Image.asset("assets/images/logout.png"),
                              SizedBox(width: 12,),
                              Text("Log out".tr(),style: TextStyle(fontSize: 14,fontWeight:FontWeight.w600,color: Colors.red),),

                            ],),
                        ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
















      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              backgroundColor: scheme.primary,
              expandedHeight: 250,
              pinned: true,
              floating: false,
              // better behavior with NestedScrollView
              toolbarHeight: 50,
              shadowColor: scheme.primary,
              title: const Text(
                "Truck",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ).tr(),
              leading: Builder(
                builder: (context) {
                  return GestureDetector(
                    onTap: () {
                      Scaffold.of(context).openDrawer();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset(
                        Images.logo,
                        fit: BoxFit.contain,
                      ),
                    ),
                  );
                },
              ),
              actions: [
                IconButton(
                  icon:
                      const Icon(Icons.notifications_none, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const NotificationView()),
                    );
                  },
                )
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 70, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Track your truck",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                          ),
                        ).tr(),
                        const SizedBox(height: 8),
                        const Text(
                          "Enter your parcel tracking number to track your truck live",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ).tr(),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.search,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child:  TextField(keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: "Tracking number".tr(),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ];
        },
        body: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          itemCount: 1 + 10,
          // 1 header + 10 items
          separatorBuilder: (_, index) {
            if (index == 0) return const SizedBox(height: 0);
            return const SizedBox(height: 12);
          },
          itemBuilder: (context, index) {
            if (index == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    "Shipping History",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ).tr(),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                ],
              );
            }

            return const ShippingHistoryItem(
              trackingNumber: "#5R9G87R",
              date: "14 May 2023",
              fromAddress: "1234 Elm Street Springfield, IL 62701",
              toAddress: "5678 Maple Avenue Seattle, WA 98101",
              statusLabel: "Delivered",
              statusBg: Color(0xffE9FFE5),
              statusText: Color(0xff29BE10),
            );
          },
        ),
      ),
    );
  }
}
