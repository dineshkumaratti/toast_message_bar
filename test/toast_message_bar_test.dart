import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_toast_message_bar/toast_message_bar.dart';

Widget _app(void Function(BuildContext) onPressed) => MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => onPressed(context),
            child: const Text('show'),
          ),
        ),
      ),
    );

void main() {
  testWidgets('shows the message and hides after its duration', (tester) async {
    await tester.pumpWidget(_app((context) {
      ToastMessageBarHelper.createSuccess(
        title: 'Saved',
        message: 'Profile updated',
        duration: const Duration(seconds: 2),
      ).show(context);
    }));

    await tester.tap(find.text('show'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile updated'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Profile updated'), findsNothing);
  });

  testWidgets('reports status changes in order', (tester) async {
    final statuses = <ToastMessageBarStatus?>[];
    late ToastMessageBar bar;
    await tester.pumpWidget(_app((context) {
      bar = ToastMessageBar(message: 'Hello', onStatusChanged: statuses.add)
        ..show(context);
    }));

    await tester.tap(find.text('show'));
    await tester.pumpAndSettle();
    expect(bar.isShowing(), isTrue);

    bar.dismiss();
    await tester.pumpAndSettle();
    expect(bar.isDismissed(), isTrue);
    expect(statuses, [
      ToastMessageBarStatus.isAppearing,
      ToastMessageBarStatus.showing,
      ToastMessageBarStatus.isHiding,
      ToastMessageBarStatus.dismissed,
    ]);
  });

  testWidgets('show completes with the result passed to dismiss',
      (tester) async {
    late Future<String?> result;
    late ToastMessageBar<String> bar;
    await tester.pumpWidget(_app((context) {
      bar = ToastMessageBar<String>(message: 'Undo?');
      result = bar.show(context);
    }));

    await tester.tap(find.text('show'));
    await tester.pumpAndSettle();
    bar.dismiss('undo');
    await tester.pumpAndSettle();
    expect(await result, 'undo');
  });

  testWidgets('routeColor without routeBlur and barBlur without borderRadius',
      (tester) async {
    await tester.pumpWidget(_app((context) {
      ToastMessageBar(
        message: 'Blocked',
        blockBackgroundInteraction: true,
        routeColor: Colors.black54,
        barBlur: 4,
      ).show(context);
    }));

    await tester.tap(find.text('show'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Blocked'), findsOneWidget);
  });

  testWidgets('does not dispose a caller-owned progress controller',
      (tester) async {
    final controller = AnimationController(
      vsync: const TestVSync(),
      duration: const Duration(seconds: 1),
    );
    late ToastMessageBar bar;
    await tester.pumpWidget(_app((context) {
      bar = ToastMessageBar(
        message: 'Uploading',
        showProgressIndicator: true,
        progressIndicatorController: controller,
      )..show(context);
    }));

    await tester.tap(find.text('show'));
    await tester.pumpAndSettle();
    bar.dismiss();
    await tester.pumpAndSettle();

    controller.forward();
    controller.dispose();
  });
}
