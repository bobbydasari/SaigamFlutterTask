import 'package:ar_flutter_plugin/datatypes/node_types.dart';
import 'package:ar_flutter_plugin/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_location_manager.dart';
import 'package:flutter/material.dart';
import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
import 'package:ar_flutter_plugin/models/ar_node.dart';
import 'package:ar_flutter_plugin/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_object_manager.dart';
import 'package:vector_math/vector_math_64.dart' as vm; // Important import!

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '3D Ring AR',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: RingARView(),
    );
  }
}

class RingARView extends StatefulWidget {
  const RingARView({Key? key}) : super(key: key); // Add this constructor

  @override
  _RingARViewState createState() => _RingARViewState();
}

class _RingARViewState extends State<RingARView> {
  ARSessionManager? arSessionManager;
  ARObjectManager? arObjectManager;

  ARNode? ringNode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("3D Ring AR View")),
      body: ARView(onARViewCreated: onARViewCreated),
    );
  }

  void onARViewCreated(
    ARSessionManager sessionManager,
    ARObjectManager objectManager,
    ARAnchorManager anchorManager,
    ARLocationManager locationManager,
  ) {
    arSessionManager = sessionManager;
    arObjectManager = objectManager;

    arSessionManager!.onInitialize(
      showFeaturePoints: false,
      showPlanes: true,
      customPlaneTexturePath:
          "assets/triangle.png", // optional, ignore if not using
      showWorldOrigin: true,
      handleTaps: false,
    );

    arObjectManager!.onInitialize();

    addRing();
  }

  Future<void> addRing() async {
    var newNode = ARNode(
      type: NodeType.webGLB,
      uri: "assets/jewlr1.glb",
      scale: vm.Vector3(0.5, 0.5, 0.5),
      position: vm.Vector3(0, 0, -0.5),
      rotation: vm.Vector4(1, 0, 0, 0),
    );

    bool? didAdd = await arObjectManager!.addNode(newNode);
    if (didAdd!) {
      ringNode = newNode;
    }
  }

  @override
  void dispose() {
    arSessionManager?.dispose();
    super.dispose();
  }
}
