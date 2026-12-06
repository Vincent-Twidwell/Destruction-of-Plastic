import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ai_barcode_scanner/ai_barcode_scanner.dart';

class scanner {
  const scanner();

  ///
  ///Returns record containing the (String) barcode data and (String) barcode type
  ///If scan is cancelled returns two empty strings
  ///Add async modifier to whichever method calls this one
  ///
  static Future<(String data, String type)> getBarcodeInfoFromScan(
    BuildContext context,
  ) async {
    final capture = await showAiBarcodeScanner(context);

    if (capture == null) {
      return ("", "");
    }

    //I was running the app and I got an error after scanning a barcode in the
    // home_screen and took me to the return of the scanner getBarcodeInfoFromScan method
    // I searched and it was because the scanner was returning null for the firstBarcode and I was trying to access the rawValue and
    // type.name of a null object so I added a check for null
    //  and return empty strings if it is null and it doesn't crash anymore
    return (
      capture.firstBarcode?.rawValue ?? "",
      capture.firstBarcode?.type.name ?? "",
    );
  }
}
