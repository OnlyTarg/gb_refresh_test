// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:growthbook_sdk_flutter/growthbook_sdk_flutter.dart';

late GrowthBookSDK sdk;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  sdk = await GBSDKBuilderApp(
    apiKey: const String.fromEnvironment('GROWTHBOOK_API_KEY'),
    hostURL: "https://cdn.growthbook.io",
    client: DioClient(),
    attributes: {
      "userId": "test1234",
    },
    growthBookTrackingCallBack: (_) {},
  ).initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: FeatureDemoPage(),
    );
  }
}

class FeatureDemoPage extends StatefulWidget {
  const FeatureDemoPage({super.key});

  @override
  State<FeatureDemoPage> createState() => _FeatureDemoPageState();
}

class _FeatureDemoPageState extends State<FeatureDemoPage> {
  String featureValue = 'Loading...';

  @override
  void initState() {
    super.initState();
    _updateFeatureValue();
  }

  void _updateFeatureValue() async {
    setState(() {
      final value = sdk.feature('test-flag').value ?? '⚠️ null value';
      final value2 = sdk.feature('test-flag').value ?? '⚠️ null value';
      print('Current value: $value');
      print('Current value: $value2');

      featureValue = value2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GrowthBook Feature Demo')),
      body: Center(
        child: Builder(builder: (context) {
          return Text(
            'Feature value: $featureValue',
            style: const TextStyle(fontSize: 20),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _updateFeatureValue,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
