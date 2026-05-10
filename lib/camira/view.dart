import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../details/details.dart';

class QrScannerView extends StatefulWidget {
  const QrScannerView({super.key});

  @override
  State<QrScannerView> createState() => _QrScannerViewState();
}

class _QrScannerViewState extends State<QrScannerView> {
  final MobileScannerController controller = MobileScannerController();
  String? scannedCode;
  bool isScanned = false;
  bool scanFailed = false;

  final List<String> requiredKeys = [
    "color",
    "brand",
    "plate_number",
    "plate_letters",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QR Scanner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => controller.toggleTorch(),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 4,
                child: MobileScanner(
                  controller: controller,
                  onDetect: (BarcodeCapture capture) {
                    if (isScanned) return;

                    final Barcode barcode = capture.barcodes.first;
                    final String? code = barcode.rawValue;

                    if (code == null) return;

                    setState(() {
                      scannedCode = code;
                      isScanned = true;
                    });


                    Map<String, dynamic>? qrData;
                    try {
                      qrData = jsonDecode(code.replaceAll("'", '"'));
                    } catch (e) {
                      qrData = null;
                    }

                    if (qrData != null &&
                        requiredKeys.every((key) => qrData!.containsKey(key))) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetailsView(qrData: qrData!),
                        ),
                      ).then((_) {
                        setState(() {
                          isScanned = false;
                          scannedCode = null;
                          scanFailed = false;
                        });
                      });
                    } else {
                      setState(() {
                        scanFailed = true;
                        isScanned = true;
                      });
                    }
                  },
                ),
              ),
              // Expanded(
              //   flex: 1,
              //   child: Center(
              //     child: scannedCode == null
              //         ? const Text(
              //       'Scan a QR code',
              //       style: TextStyle(fontSize: 18),
              //     )
              //         : Text(
              //       'Result:\n$scannedCode',
              //       textAlign: TextAlign.center,
              //       style: const TextStyle(
              //         fontSize: 16,
              //         fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
          if (scanFailed)
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error, color: Colors.white),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Error: QR code is invalid!',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          scanFailed = false;
                          scannedCode = null;
                          isScanned = false;
                        });
                      },
                      child: const Icon(Icons.refresh, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
