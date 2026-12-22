import 'package:flutter_riverpod/flutter_riverpod.dart';

class ConfirmExitDialogReq {
  final String title;
  final String message;
  final void Function() onConfirm;

  ConfirmExitDialogReq({
    required this.title,
    required this.message,
    required this.onConfirm,
  });
}

class ConfrimDialogExitNotifer extends Notifier<ConfirmExitDialogReq?> {
  @override
  ConfirmExitDialogReq? build() => null;

  void requestConfirm({
    required String title,
    required String message,
    required void Function() onConfirm,
  }) {
    state = ConfirmExitDialogReq(
      title: title,
      message: message,
      onConfirm: onConfirm,
    );
  }

  void clear() => state = null;
}

final confrimDialogExitProvider =
    NotifierProvider<ConfrimDialogExitNotifer, ConfirmExitDialogReq?>(
      ConfrimDialogExitNotifer.new,
    );
