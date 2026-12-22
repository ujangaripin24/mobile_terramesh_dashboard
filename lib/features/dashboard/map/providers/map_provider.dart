import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:mobile_terramesh_desktop/features/dashboard/map/data/map_data.dart';

final mapConfigProvider = Provider<MapConfigData>((ref) {
  return MapConfigData.initial();
});

class MapControllerNotifier extends Notifier<MapboxMap?> {
  @override
  MapboxMap? build() => null;

  void setController(MapboxMap controller) {
    state = controller;
  }

  Future<void> flyTo({
    required double latitude,
    required double longitude,
    double zoom = 15.0,
  }) async {
    await state?.flyTo(
      CameraOptions(
        center: Point(coordinates: Position(longitude, latitude)),
        zoom: zoom,
      ),
      MapAnimationOptions(duration: 1000),
    );
  }
}

final mapControllerProvider =
    NotifierProvider<MapControllerNotifier, MapboxMap?>(
      MapControllerNotifier.new,
    );
