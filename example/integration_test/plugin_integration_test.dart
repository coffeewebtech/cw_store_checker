import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:cw_store_checker/cw_store_checker.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('getSource returns a Source', (WidgetTester tester) async {
    final Source source = await CwStoreChecker.getSource;
    expect(source, isA<Source>());
  });
}
