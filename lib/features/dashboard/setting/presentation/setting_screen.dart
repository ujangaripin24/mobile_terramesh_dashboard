import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_terramesh_desktop/core/widget/confirm_dialog.dart';
import 'package:mobile_terramesh_desktop/core/widget/dashboard_header.dart';
import 'package:mobile_terramesh_desktop/features/dashboard/setting/providers/setting_provides.dart';

class SettingeScreen extends ConsumerWidget {
  const SettingeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<ConfirmExitDialogReq?>(confrimDialogExitProvider, (
      prev,
      next,
    ) async {
      if (next == null) return;

      final isConfirm = await showConfirmDialog(
        context: context,
        title: next.title,
        message: next.message,
      );
      ref.read(confrimDialogExitProvider.notifier).clear();

      if (isConfirm) {
        next.onConfirm();
      }
    });

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFF050811),
      appBar: const DashboardHeader(),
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

                _buildSectionTitle("AKUN & KEAMANAN"),
                const SizedBox(height: 10),
                _GlassCard(
                  children: [
                    _SettingTile(
                      icon: Icons.person_outline_rounded,
                      title: "Profil Pengguna",
                      subtitle: "Ubah nama, foto, dan informasi akun",
                      onTap: () {},
                    ),
                    const _GlassDivider(),
                    _SettingTile(
                      icon: Icons.lock_outline_rounded,
                      title: "Ubah Kata Sandi",
                      subtitle: "Perbarui keamanan kredensial Anda",
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                _buildSectionTitle("PREFERENSI"),
                const SizedBox(height: 10),
                _GlassCard(
                  children: [
                    _SettingTile(
                      icon: Icons.notifications_none_rounded,
                      title: "Notifikasi",
                      subtitle: "Atur pemberitahuan sistem",
                      trailing: Switch(
                        value: true,
                        activeColor: const Color(0xFF38BDF8),
                        activeTrackColor: const Color(0xFF1E3A8A),
                        onChanged: (val) {},
                      ),
                    ),
                    const _GlassDivider(),
                    _SettingTile(
                      icon: Icons.language_rounded,
                      title: "Bahasa",
                      subtitle: "Indonesia",
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                _GlassCard(
                  borderColor: Colors.redAccent.withOpacity(0.35),
                  children: [
                    _SettingTile(
                      icon: Icons.logout_rounded,
                      iconColor: Colors.redAccent,
                      title: "Keluar Akun",
                      titleColor: Colors.redAccent,
                      subtitle: "Akhiri sesi pada perangkat ini",
                      showArrow: false,
                      onTap: () {
                        ref
                            .read(confrimDialogExitProvider.notifier)
                            .requestConfirm(
                              title: "Anda ingin keluar?",
                              message: "anda akan keluar",
                              onConfirm: () {
                                context.go("/login");
                              },
                            );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF60A5FA),
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  final List<Widget> children;
  final Color? borderColor;

  const _GlassCard({required this.children, this.borderColor});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A).withOpacity(0.55),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: borderColor ?? const Color(0xFF3B82F6).withOpacity(0.28),
              width: 1.2,
            ),
          ),
          child: Column(children: children),
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final String title;
  final Color? titleColor;
  final String subtitle;
  final Widget? trailing;
  final bool showArrow;
  final VoidCallback? onTap;

  const _SettingTile({
    required this.icon,
    this.iconColor,
    required this.title,
    this.titleColor,
    required this.subtitle,
    this.trailing,
    this.showArrow = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (iconColor ?? const Color(0xFF2563EB)).withOpacity(0.18),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: (iconColor ?? const Color(0xFF3B82F6)).withOpacity(
                    0.3,
                  ),
                ),
              ),
              child: Icon(
                icon,
                color: iconColor ?? const Color(0xFF60A5FA),
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: titleColor ?? Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.blueGrey.shade300,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null)
              trailing!
            else if (showArrow)
              Icon(
                Icons.chevron_right_rounded,
                color: Colors.blueGrey.shade400,
              ),
          ],
        ),
      ),
    );
  }
}

class _GlassDivider extends StatelessWidget {
  const _GlassDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 60,
      color: const Color(0xFF3B82F6).withOpacity(0.15),
    );
  }
}
