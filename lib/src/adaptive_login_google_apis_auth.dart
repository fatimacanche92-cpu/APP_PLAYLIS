import 'package:googleapis_auth/googleapis_auth.dart';

class DesktopUser {
  final String email;
  DesktopUser({required this.email});
}

Future<DesktopUser?> adaptiveSignIn(ClientId clientId, List<String> scopes) async {
  // Simula login en Desktop
  return DesktopUser(email: 'usuario@desktop.com');
}
