import 'package:flutter/material.dart';
import 'package:flutter_toast_message_bar/toast_message_bar.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Opening the web build with ?showcase renders every bar at once, for screenshots.
    final showcase = Uri.base.queryParameters.containsKey('showcase');
    return MaterialApp(
      title: 'Toast Message Bar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          colorSchemeSeed: const Color(0xFF38BDF8), useMaterial3: true),
      home: showcase ? const ShowcasePage() : const DemoPage(),
    );
  }
}

class DemoPage extends StatefulWidget {
  const DemoPage({super.key});

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _upload =
      AnimationController(vsync: this, duration: const Duration(seconds: 3));

  @override
  void dispose() {
    _upload.dispose();
    super.dispose();
  }

  void _success() => ToastMessageBarHelper.createSuccess(
        title: 'Payment received',
        message: 'Your order #4821 is confirmed.',
      ).show(context);

  void _info() => ToastMessageBarHelper.createInformation(
        title: 'New version available',
        message: 'Restart the app to update.',
      ).show(context);

  void _error() => ToastMessageBarHelper.createError(
        title: 'Upload failed',
        message: 'Check your connection and try again.',
      ).show(context);

  void _action() {
    late ToastMessageBar<bool> bar;
    bar = ToastMessageBar<bool>(
      message: 'Message archived',
      margin: const EdgeInsets.all(12),
      borderRadius: BorderRadius.circular(12),
      mainButton: TextButton(
        onPressed: () => bar.dismiss(true),
        child: const Text('UNDO', style: TextStyle(color: Color(0xFF38BDF8))),
      ),
      duration: const Duration(seconds: 4),
    );
    bar.show(context).then((undo) {
      if (undo == true && mounted) {
        ToastMessageBarHelper.createInformation(message: 'Restored')
            .show(context);
      }
    });
  }

  void _loading() {
    _upload.forward(from: 0);
    ToastMessageBar(
      title: 'Uploading photos',
      message: '3 of 12 files',
      showProgressIndicator: true,
      progressIndicatorController: _upload,
      progressIndicatorBackgroundColor: Colors.white24,
      duration: const Duration(seconds: 3),
    ).show(context);
  }

  void _top() => ToastMessageBar(
        title: 'Top position',
        message: 'Swipe up to dismiss.',
        toastMessageBarPosition: ToastMessageBarPosition.top,
        margin: const EdgeInsets.all(12),
        borderRadius: BorderRadius.circular(12),
        backgroundGradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFF38BDF8)]),
        duration: const Duration(seconds: 3),
      ).show(context);

  @override
  Widget build(BuildContext context) {
    final actions = {
      'Success': _success,
      'Info': _info,
      'Error': _error,
      'Action with undo': _action,
      'Loading': _loading,
      'Top with gradient': _top,
    };
    return Scaffold(
      appBar: AppBar(title: const Text('Toast Message Bar')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          for (final entry in actions.entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: FilledButton.tonal(
                  onPressed: entry.value, child: Text(entry.key)),
            ),
        ],
      ),
    );
  }
}

class ShowcasePage extends StatelessWidget {
  const ShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final rounded = BorderRadius.circular(12);
    final bars = <Widget>[
      ToastMessageBar(
        title: 'Payment received',
        message: 'Your order #4821 is confirmed.',
        icon: Icon(Icons.check_circle, color: Colors.green[300]),
        leftBarIndicatorColor: Colors.green[300],
        borderRadius: rounded,
        shouldIconPulse: false,
      ),
      ToastMessageBar(
        title: 'New version available',
        message: 'Restart the app to update.',
        icon: Icon(Icons.info_outline, color: Colors.blue[300]),
        leftBarIndicatorColor: Colors.blue[300],
        borderRadius: rounded,
        shouldIconPulse: false,
      ),
      ToastMessageBar(
        title: 'Upload failed',
        message: 'Check your connection and try again.',
        icon: Icon(Icons.warning, color: Colors.red[300]),
        leftBarIndicatorColor: Colors.red[300],
        borderRadius: rounded,
        shouldIconPulse: false,
      ),
      ToastMessageBar(
        message: 'Message archived',
        borderRadius: rounded,
        mainButton: TextButton(
          onPressed: () {},
          child: const Text('UNDO', style: TextStyle(color: Color(0xFF38BDF8))),
        ),
      ),
      ToastMessageBar(
        title: 'Fully customisable',
        message: 'Gradients, borders, shadows, blur and position.',
        borderRadius: rounded,
        backgroundGradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFF38BDF8)]),
      ),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final bar in bars)
                Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: bar),
            ],
          ),
        ),
      ),
    );
  }
}
