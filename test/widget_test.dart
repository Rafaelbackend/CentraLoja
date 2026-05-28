import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:centraloja/main.dart';
import 'package:centraloja/state/cart_state.dart';

void main() {
  testWidgets('app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CartState(),
        child: const CentraLojaApp(),
      ),
    );
    await tester.pumpAndSettle();
  });
}
