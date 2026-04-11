
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:cadastro_app/main.dart';
import 'package:cadastro_app/controllers/form_provider.dart';

void main() {
  testWidgets('Registration Page loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => FormProvider(),
        child: const MainApp(),
      ),
    );

    expect(find.text('Novo Cadastro'), findsOneWidget);
    expect(find.text('CADASTRAR'), findsOneWidget);
  });
}
