import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants.dart';
import 'prefs_provider.dart';

/// State is `true` when the user is logged in.
class AuthNotifier extends Notifier<bool> {
  @override
  bool build() {
    return ref.read(sharedPreferencesProvider).getBool(prefsLoggedInKey) ??
        false;
  }

  Future<void> login() async {
    await ref.read(sharedPreferencesProvider).setBool(prefsLoggedInKey, true);
    state = true;
  }

  Future<void> logout() async {
    await ref.read(sharedPreferencesProvider).setBool(prefsLoggedInKey, false);
    state = false;
  }
}

final authProvider = NotifierProvider<AuthNotifier, bool>(AuthNotifier.new);
