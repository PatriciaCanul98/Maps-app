import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _controller;

  final CameraPosition _initialPosition = CameraPosition(
    target: LatLng(25.67540511892949, -100.21971134395093),
    zoom: 18,
  );

  final Set<Marker> _markers = {
    Marker(
      markerId: MarkerId('Patty'),
      position: LatLng(25.67540511892949, -100.21971134395093),
      infoWindow: InfoWindow(title: 'Mi restaurante'),
    ),
  };

  void addMarker(LatLng latLong) async {
    TextEditingController _textController = TextEditingController();

    String? title = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Añade un título'),
          content: TextField(
            controller: _textController,
            decoration: InputDecoration(hintText: 'Restaurante ...'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(null),
              child: Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(_textController.text),
              child: Text('Guardar'),
            ),
          ],
        );
      },
    );

    if (title != null && title.isNotEmpty) {
      setState(() {
        _markers.add(
          Marker(
            markerId: MarkerId(latLong.toString()),
            position: latLong,
            infoWindow: InfoWindow(title: title),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mapa chido')),
      body: GoogleMap(
        initialCameraPosition: _initialPosition,
        onMapCreated: (controller) {
          _controller = controller;
        },
        mapType: MapType.normal,
        markers: _markers,
        onTap: (LatLong) => addMarker(LatLong),
      ),
    );
  }
}
