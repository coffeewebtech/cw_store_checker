# cw_store_checker

Detect the install source of an Android APK or iOS IPA (Play Store, App Store,
TestFlight, sideload, OEM stores).

Maintained fork of [`store_checker`](https://github.com/ravitejaavv/store_checker)
(MIT) with Swift Package Manager support.

## Usage

```dart
import 'package:cw_store_checker/cw_store_checker.dart';

final source = await CwStoreChecker.getSource;
```

## Migration from `store_checker`

```dart
// Before
import 'package:store_checker/store_checker.dart';
final source = await StoreChecker.getSource;

// After
import 'package:cw_store_checker/cw_store_checker.dart';
final source = await CwStoreChecker.getSource;
```

`Source` enum values are unchanged.
