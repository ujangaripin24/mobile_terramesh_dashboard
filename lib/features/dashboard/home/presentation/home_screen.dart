import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_terramesh_desktop/core/widget/confirm_dialog.dart';
import 'package:mobile_terramesh_desktop/core/widget/dashboard_header.dart';
import 'package:mobile_terramesh_desktop/features/dashboard/home/providers/home_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isActive = ref.watch(isActiveProviderDashboard);
    final isChange = ref.watch(isChangeProviderDashboard);

    ref.listen<ConfirmDialogRequest?>(confirmDialogProvider, (
      prev,
      next,
    ) async {
      if (next == null) return;

      final isConfirmed = await showConfirmDialog(
        context: context,
        title: next.title,
        message: next.message,
      );

      ref.read(confirmDialogProvider.notifier).clear();

      if (isConfirmed) {
        next.onConfirm();
      }
    });

    return Scaffold(
      appBar: const DashboardHeader(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Dashboard page", style: TextStyle(fontSize: 24)),
            ElevatedButton(
              onPressed: () =>
                  ref.read(isActiveProviderDashboard.notifier).toggle(),
              style: ElevatedButton.styleFrom(
                backgroundColor: isActive ? Colors.green : Colors.red,
                foregroundColor: Colors.white,
              ),
              child: Text(isActive ? "Benar" : "Bohong"),
            ),
            ElevatedButton(
              onPressed: () =>
                  ref.read(isChangeProviderDashboard.notifier).toggle(),
              style: ElevatedButton.styleFrom(
                backgroundColor: isChange ? Colors.yellow : Colors.blue,
                foregroundColor: isChange ? Colors.black : Colors.white,
              ),
              child: Text(isChange ? "Berubah" : "Tidak Berubah"),
            ),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(confirmDialogProvider.notifier)
                    .requestConfirm(
                      title: "Hapus Data",
                      message: "Anda yakin ingin hapus data?",
                      onConfirm: () {
                        ref.read(isActiveProviderDashboard.notifier).toggle();
                      },
                    );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text("Buka Confirm Alert"),
            ),
          ],
        ),
      ),
    );
  }
}
