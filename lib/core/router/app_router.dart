import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_terramesh_desktop/features/auth/presentation/login_screen.dart';
import 'package:mobile_terramesh_desktop/core/widget/dashboard_menu.dart';
import 'package:mobile_terramesh_desktop/features/dashboard/home/presentation/home_screen.dart';
import 'package:mobile_terramesh_desktop/features/dashboard/map/presentation/map_screen.dart';
import 'package:mobile_terramesh_desktop/features/dashboard/profile/presentation/profile_screen.dart';
import 'package:mobile_terramesh_desktop/features/dashboard/setting/presentation/setting_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return DashboardShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard/map',
                builder: (context, state) => const MapScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard/setting',
                builder: (context, state) => const SettingeScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
