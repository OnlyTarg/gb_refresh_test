import 'package:flutter/material.dart';
import 'package:growthbook_sdk_flutter/growthbook_sdk_flutter.dart';

late GrowthBookSDK sdk;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  sdk = await GBSDKBuilderApp(
    apiKey: "",
    hostURL: "https://cdn.growthbook.io/",
    attributes: {},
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

  void _updateFeatureValue() {
    final value = sdk.feature('test-flag').value;
    setState(() {
      featureValue = value ?? '⚠️ null value';
    });
  }

  void _refreshFeatures() {
    sdk.refresh(); // async, not awaited
    _updateFeatureValue(); // runs immediately
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GrowthBook Feature Demo')),
      body: Center(
        child: Text(
          'Feature value: $featureValue',
          style: const TextStyle(fontSize: 20),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _refreshFeatures,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
