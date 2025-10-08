import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'adaptive_login_google_sign_in.dart'
    if (dart.library.io) 'adaptive_login_google_apis_auth.dart';

typedef LoginButtonBuilder = Widget Function({VoidCallback? onPressed});

class PlatformLogin extends StatelessWidget {
  const PlatformLogin({
    super.key,
    required this.clientId,
    required this.scopes,
    required this.loginButtonBuilder,
  });

  final dynamic clientId;
  final List<String> scopes;
  final LoginButtonBuilder loginButtonBuilder;

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      // Web: usar widget de Google Sign-In
      return AdaptiveLoginGoogleSignIn.build(
        onSignedIn: (token) {
          print('✅ Token web obtenido: $token');
          // Guardar token en tu estado global
          // context.read<AuthedUserPlaylists>().login(token);
          Navigator.of(context).pushReplacementNamed('/');
        },
      );
    } else {
      // Móvil / escritorio
      return loginButtonBuilder(onPressed: () {
        print('✅ Botón móvil presionado');
      });
    }
  }
}
