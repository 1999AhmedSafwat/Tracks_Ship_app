import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../home/home.dart';
import '../navigator/navigator.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final Dio _dio = Dio();

  Future<Map<String, String>?> _login(String name, dynamic password,
      BuildContext context) async {
    try {
      Map<String, dynamic> body = {
        "name": name,
        "password": password,
      };

      final response = await _dio.post(
        'https://api.escuelajs.co/api/v1/auth/login',
        data: body,
      );

      if (response.statusCode == 201) {
        final responseData = response.data;
        String accessToken = responseData['access_token'];
        String refreshToken = responseData['refresh_token'];


        return {'access_token': accessToken,
          'refresh_token': refreshToken,

        };
      } else {
        print("login Faild ${response.data}");
        return null;
      }
    } on DioError catch (e) {
      print("Error: ${e.response?.data ?? e.message}");
      return null;
    }
  }


  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(24),
          children: [
            SizedBox(
                height: 60
            ),
            Text(
              "Hello, Login to continue using your app".tr(),
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 50),

            TextFormField(


             // keyboardType: TextInputType.text,
             // obscureText: isPasswordHidden,
              decoration: InputDecoration(border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24)),
                  labelText: "User Name".tr(),

                  prefixIcon: Image.asset(
                    "assets/images/Message 36.png",
                  )
              ),
            ),
            SizedBox(height: 30,),


            TextFormField(
              controller: passwordController,

              keyboardType: TextInputType.text,
              obscureText: isPasswordHidden,
              decoration: InputDecoration(border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24)),
                  labelText: "Password".tr(),
                  suffixIcon: IconButton(
                    icon: Icon(isPasswordHidden
                        ? Icons.visibility_off
                        : Icons.visibility,),
                    onPressed: () {
                      isPasswordHidden = !isPasswordHidden;
                      setState(() {});
                    },
                  ),
                  prefixIcon: Image.asset(
                    "assets/images/iconpasword.png",
                  )
              ),
            ),


            TextButton(

                onPressed: () {

                },
                child: Row(mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("Forget Password?").tr(),
                  ],
                )),
            SizedBox(
              height: 30,
            ),

            Container(height: 60,
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 5),
                child: FilledButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) => NavigatorView(),));
                    },
                    child: Text(
                      "Login".tr(), style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 16),
                    ))),
            SizedBox(
              height: 58,
            ),

          ],
        ),
      ),
    );
  }
}

