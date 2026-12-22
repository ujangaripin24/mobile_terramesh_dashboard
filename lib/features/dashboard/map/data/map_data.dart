import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class MapConfigData {
  final double latitude;
  final double longitude;
  final double zoom;
  final String styleUri;

  const MapConfigData({
    required this.latitude,
    required this.longitude,
    required this.zoom,
    required this.styleUri,
  });

  factory MapConfigData.initial() {
    return const MapConfigData(
      latitude: -6.9175,
      longitude: 107.6191,
      zoom: 13.0,
      styleUri: MapboxStyles.STANDARD,
    );
  }

  CameraViewportState toViewportState() {
    return CameraViewportState(
      center: Point(coordinates: Position(longitude, latitude)),
      zoom: zoom,
      bearing: 0,
      pitch: 0,
    );
  }
}
