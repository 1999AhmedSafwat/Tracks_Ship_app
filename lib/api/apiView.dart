import 'package:architecture/api/apiData.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class Apiview extends StatefulWidget {
  const Apiview({super.key});

  @override
  State<Apiview> createState() => _ApiviewState();
}

class _ApiviewState extends State<Apiview> {
  final Dio _dio = Dio();
  // List<Apidata> Data = [];
  String dataText = "";

  Future<void> _fetchData() async {
    print("beforeFetchData");
    try {
      final response = await _dio.get("https://munsam.anvil.app/_/api/tasks");
      if (response.statusCode == 200) {
        setState(() {
          dataText = response.data['test'] ?? "No Data";
          print(dataText);
        });
        print(response);
      };
    } catch (e) {
      print("Error $e");
    }
  }



  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API Data View")),
      body: Center(
        child: dataText.isEmpty
            ? const CircularProgressIndicator()
            : Text(
          dataText, // عرض نص البيانات
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
