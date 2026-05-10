// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter_zxing/flutter_zxing.dart';
// import 'package:flutter/material.dart';
// import 'dart:convert';
// import '../notification/notification.dart';
// import '../details/details.dart';
// import 'package:vibration/vibration.dart';
//
// class QRScannerPage extends StatefulWidget {
//   const QRScannerPage({super.key});
//
//   @override
//   State<QRScannerPage> createState() => _QRScanPageState();
// }
//
// class _QRScanPageState extends State<QRScannerPage> {
//   bool isScanning = false;
//   bool isCameraActive = true;
//   Map<String, dynamic>? qrData;
//
//   Map<String, dynamic>? parseQr(String code) {
//     try {
//       final decoded = jsonDecode(code);
//       if (decoded is Map<String, dynamic>) {
//         if (decoded.containsKey('plate_number') &&
//             decoded.containsKey('plate_letters') &&
//             decoded.containsKey('brand') &&
//             decoded.containsKey('color')) {
//           return decoded;
//         }
//       }
//     } catch (_) {
//       return null;
//     }
//
//   }
//
//   void _showError() async {
//     if (await Vibration.hasVibrator() ?? false) {
//       Vibration.vibrate(duration: 100);
//     }
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Failed ❌'.tr()),
//         backgroundColor: Colors.red,
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final scheme = Theme.of(context).colorScheme;
//
//     return Scaffold(
//       backgroundColor: scheme.primary,
//       appBar: AppBar(
//         title: const Text('Scan QR code', style: TextStyle(color: Colors.white)).tr(),
//         centerTitle: true,
//         backgroundColor: scheme.primary,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.notifications_none, color: Colors.white),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => NotificationView()),
//               );
//             },
//           ),
//         ],
//       ),
//       body: Stack(
//         children: [
//           ReaderWidget(
//             showGallery: false,
//             scanDelay: Duration(milliseconds: 100),
//             showToggleCamera: false,
//             onScan: (result) async {
//               if (isScanning) return;
//               setState(() => isScanning = true);
//
//               qrData = parseQr(result as String);
//
//               if (qrData != null) {
//
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => DetailsView(scannedCode: '',
//                       // plate_number: qrData!['plate_number'],
//                       // plate_letters: qrData!['plate_letters'],
//                       // brand: qrData!['brand'],
//                       // color: qrData!['color'],
//                     ),
//                   ),
//                 );
//               } else {
//
//                 _showError();
//               }
//
//               setState(() => isScanning = false);
//             },
//           ),
//
//
//           if (isCameraActive)
//             Positioned(
//               bottom: 20,
//               left: 0,
//               right: 0,
//               child: Center(
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.5),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//
//                   child: const Text(
//                     'Scanning...',
//                     style: TextStyle(color: Colors.white, fontSize: 16),
//                   ).tr(),
//                 ),
//               ),
//             )
//         ],
//       ),
//     );
//   }
// }
