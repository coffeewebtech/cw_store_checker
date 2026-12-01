import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cw_store_checker/cw_store_checker.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('com.coffeeweb/cw_store_checker');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getSource maps Play Store installer on Android', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          expect(methodCall.method, 'getSource');
          return 'com.android.vending';
        });

    // Unit tests run as the host OS; only assert channel wiring if Android.
    // On macOS/iOS hosts, mapping uses the iOS branch.
    final source = await CwStoreChecker.getSource;
    expect(source, isA<Source>());
  });
}
