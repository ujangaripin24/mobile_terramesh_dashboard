import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_terramesh_desktop/core/widget/dashboard_header.dart';

class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const DashboardHeader(),
      body: Center(
        child: Text("Map", style: TextStyle(color: Colors.red)),
      ),
    );
  }
}
