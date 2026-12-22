import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_terramesh_desktop/features/auth/providers/auth_provider.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isActive = ref.watch(isActiveProvider);
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFF050811),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF04070D),
                  Color(0xFF0A192F),
                  Color(0xFF030508),
                ],
              ),
            ),
          ),

          Positioned(
            top: 90,
            right: -60,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF1D4ED8).withOpacity(0.28),
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            left: -70,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF0284C7).withOpacity(0.22),
              ),
            ),
          ),

          SafeArea(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              children: [
                const Text(
                  "Pengaturan",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Kelola akun dan preferensi aplikasi",
                  style: TextStyle(
                    color: Colors.blueGrey.shade300,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 24),

                Center(
                  child: Column(
                    children: [
                      Text(
                        "Halaman login wkwk",
                        style: TextStyle(fontSize: 24),
                      ),
                      ElevatedButton(
                        onPressed: () => context.go('/dashboard/home'),
                        child: Text("Login"),
                      ),
                      ElevatedButton(
                        onPressed: () =>
                            ref.read(isActiveProvider.notifier).toggle(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isActive ? Colors.green : Colors.red,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(
                          isActive ? "True Active" : "False Non Active",
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
