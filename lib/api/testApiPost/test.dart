import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'apiService.dart';

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body:Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [  Center(child: Text("TestApiPost",style: TextStyle(fontSize: 40,fontWeight: FontWeight.w700),)),

        ElevatedButton(
        onPressed: () async {
    try {
    final response = await ApiService.sendUserData(
    name: 'Ahmed',
    email: 'ahmed@gmail.com',
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
    ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('✅ Data sent successfully')),
    );
    } else {
    ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(' Status: ${response.statusCode}')),
    );
    }
    } on DioException catch (e) {
    // 👇 أهم 3 سطور
    print('ERROR TYPE: ${e.type}');
    print('STATUS CODE: ${e.response?.statusCode}');
    print('RESPONSE DATA: ${e.response?.data}');

    ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('❌ Failed to send data')),
    );
    } catch (e) {
    print('UNKNOWN ERROR: $e');
    }
    },


          child: const Text('Send Data'),
        ),
      ],)

      ,);
  }
}
