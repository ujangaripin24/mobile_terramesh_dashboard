import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_terramesh_desktop/features/dashboard/map/providers/map_provider.dart';

class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(mapConfigProvider);

    return Scaffold(
      body: MapWidget(
        key: const ValueKey('mapbox_widget'),
        styleUri: config.styleUri,
        viewport: config.toViewportState(),
        onMapCreated: (MapboxMap mapboxMap) {
          ref.read(mapControllerProvider.notifier).setController(mapboxMap);
        },
      ),
    );
  }
}
