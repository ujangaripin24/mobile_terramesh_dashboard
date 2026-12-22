import 'package:flutter_riverpod/flutter_riverpod.dart';

class IsActiveNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() {
    state = !state;
  }
}

final isActiveProvider = NotifierProvider<IsActiveNotifier, bool>(
  IsActiveNotifier.new,
);
