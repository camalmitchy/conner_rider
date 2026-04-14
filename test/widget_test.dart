import 'package:flutter_test/flutter_test.dart';
import 'package:conner_rider/main.dart';

void main() {
  testWidgets('App smoke test', (tester) async {
    await tester.pumpWidget(const CornerRiderApp());
  });
}
