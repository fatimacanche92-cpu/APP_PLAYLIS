// lib/src/adaptive_login_stub.dart

import 'package:flutter/widgets.dart';
import 'package:googleapis_auth/googleapis_auth.dart';

typedef _AdaptiveLoginButtonWidget = Widget Function({
  required VoidCallback? onPressed,
});

class PlatformLogin extends StatelessWidget {
  const PlatformLogin({
    super.key,
    required this.button,
    required this.scopes,
    required this.clientId,
  });

  final _AdaptiveLoginButtonWidget button;
  final List<String> scopes;
  final ClientId clientId;

  @override
  Widget build(BuildContext context) => throw UnimplementedError();
}
