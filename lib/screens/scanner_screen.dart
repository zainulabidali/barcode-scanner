import 'package:barcode_scanner/model/grocery_item.dart';
import 'package:barcode_scanner/provider/grocery_provider.dart';
import 'package:barcode_scanner/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan Barcode")),
      body: MobileScanner(
        onDetect: (barcodeCapture) async {
          if (_isProcessing) return; // prevent multiple triggers
          if (barcodeCapture.barcodes.isEmpty) return;

          final code = barcodeCapture.barcodes.first.rawValue;
          if (code == null) return;

          setState(() => _isProcessing = true);

          // 📡 API call
          final productName = await ApiService.fetchProductName(code);

          final item = GroceryItem(
            name: productName ?? "Item $code",
            quantity: 1,
            category: "Other",
          );

          ref.read(groceryProvider.notifier).addItem(item);

          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Added: ${item.name}")));
            Navigator.pop(context);
          }
        },
      ),
    );
  }
}
