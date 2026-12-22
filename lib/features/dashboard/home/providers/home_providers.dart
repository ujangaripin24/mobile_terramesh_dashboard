import 'package:flutter_riverpod/flutter_riverpod.dart';

class IsActiveNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() {
    state = !state;
  }
}

class ConfirmDialogRequest {
  final String title;
  final String message;
  final void Function() onConfirm;

  ConfirmDialogRequest({
    required this.title,
    required this.message,
    required this.onConfirm,
  });
}

class IsChangeDashboard extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() {
    state = !state;
  }
}

class ConfirmDialogNotifier extends Notifier<ConfirmDialogRequest?> {
  @override
  ConfirmDialogRequest? build() => null;

  void requestConfirm({
    required String title,
    required String message,
    required void Function() onConfirm,
  }) {
    state = ConfirmDialogRequest(
      title: title,
      message: message,
      onConfirm: onConfirm,
    );
  }

  void clear() => state = null;
}

final isActiveProviderDashboard = NotifierProvider<IsActiveNotifier, bool>(
  IsActiveNotifier.new,
);

final isChangeProviderDashboard = NotifierProvider<IsChangeDashboard, bool>(
  IsChangeDashboard.new,
);

final confirmDialogProvider =
    NotifierProvider<ConfirmDialogNotifier, ConfirmDialogRequest?>(
      ConfirmDialogNotifier.new,
    );
