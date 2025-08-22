import 'package:flutter/material.dart';
import 'package:growthbook_sdk_flutter/growthbook_sdk_flutter.dart';

late GrowthBookSDK sdk;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  sdk = await GBSDKBuilderApp(
    apiKey: "",
    hostURL: "https://cdn.growthbook.io/",
    client: DioClient(),
    attributes: {
      "userId": "test1234",
    },
    growthBookTrackingCallBack: (_) {},
    remoteEval: true,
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

  void _updateFeatureValue() {
    setState(() {
      featureValue = sdk.feature('test-flag').value ?? '⚠️ null value';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GrowthBook Feature Demo')),
      body: Center(
        child: Builder(builder: (context) {
          final value = sdk.feature('test-flag').value;
          featureValue = value ?? '⚠️ null value';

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
