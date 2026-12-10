// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_toast_message_bar/toast_message_bar.dart';

void main() {
  testWidgets('app on package:flutter/material.dart can show an action bar',
      (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(MaterialApp(
      home: Builder(builder: (c) {
        ctx = c;
        return const SizedBox();
      }),
    ));

    ToastMessageBar<bool>(
      message: 'Archived',
      mainButton: TextButton(onPressed: () {}, child: const Text('UNDO')),
      duration: const Duration(seconds: 3),
    ).show(ctx);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 900));

    expect(find.text('UNDO'), findsOneWidget);
    await tester.tap(find.text('UNDO'));
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('bar text uses the app theme font', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(fontFamily: 'AppFont'),
      home: Builder(builder: (c) {
        ctx = c;
        return const SizedBox();
      }),
    ));

    ToastMessageBar(message: 'Hello', duration: const Duration(seconds: 3))
        .show(ctx);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 900));

    final style = DefaultTextStyle.of(tester.element(find.text('Hello'))).style;
    final text = tester.widget<Text>(find.text('Hello'));
    expect(style.merge(text.style).fontFamily, 'AppFont');
    await tester.pump(const Duration(seconds: 4));
  });

  test('createLoading still accepts the deprecated indicator argument', () {
    final bar = ToastMessageBarHelper.createLoading(
      message: 'Uploading',
      linearProgressIndicator: const LinearProgressIndicator(),
    );
    expect(bar.showProgressIndicator, isTrue);
  });

  test('createLoading works without the indicator argument', () {
    final bar = ToastMessageBarHelper.createLoading(message: 'Uploading');
    expect(bar.showProgressIndicator, isTrue);
  });
}
