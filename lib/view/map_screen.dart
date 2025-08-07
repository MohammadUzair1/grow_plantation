import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:grow_plantation3/model/plants_model.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _mapController;
  Set<Marker> _markers = {};
  late BitmapDescriptor _goodMarker;
  late BitmapDescriptor _moderateMarker;
  late BitmapDescriptor _poorMarker;
  late BitmapDescriptor _defaultMarker;

  @override
  void initState() {
    super.initState();
    _loadCustomMarkers();
  }

  Future<void> _loadCustomMarkers() async {
    _goodMarker = await BitmapDescriptor.asset(
      ImageConfiguration(size: Size(48, 48)),
      'assets/images/good.png',
    );
    _moderateMarker = await BitmapDescriptor.asset(
      ImageConfiguration(size: Size(48, 48)),
      'assets/images/moderate.png',
    );
    _poorMarker = await BitmapDescriptor.asset(
      ImageConfiguration(size: Size(48, 48)),
      'assets/images/poor.png',
    );
    _defaultMarker = BitmapDescriptor.defaultMarker;

    _loadTrees();
  }

  Future<void> _loadTrees() async {
    final snapshot =
        await FirebaseFirestore.instance.collection('plants').get();

    final markers = snapshot.docs.map((doc) {
      final data = PlantsModel.fromMap(doc.data());
      return Marker(
        markerId: MarkerId(doc.id),
        infoWindow: InfoWindow(
          title: data.specie,
          onTap: () {
            _showTreeInfo(context, data);
          },
          snippet: "Health: ${data.healthStatus}\nDate: ${data.date}\n",
        ),
        position: LatLng(data.lat, data.lng),
        icon: _getCustomMarker(data.healthStatus),
      );
    }).toSet();

    setState(() {
      _markers = markers;
    });
  }

  BitmapDescriptor _getCustomMarker(String status) {
    switch (status.toLowerCase()) {
      case 'good':
        return _goodMarker;
      case 'moderate':
        return _moderateMarker;
      case 'poor':
        return _poorMarker;
      default:
        return _defaultMarker;
    }
  }

  void _showTreeInfo(BuildContext context, PlantsModel tree) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(tree.specie),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Specie: ${tree.specie}"),
            Text("Health Status: ${tree.healthStatus}"),
            Text("Date: ${tree.date.split(' ')[0]}"),
            Text("Last Updated By: ${tree.lastUpdatedBy}"),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: Text('Close')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Plants")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(24.9172, 67.0924),
          zoom: 12,
        ),
        onMapCreated: (controller) => _mapController = controller,
        markers: _markers,
      ),
    );
  }
}
