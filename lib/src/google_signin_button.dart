import 'dart:html' as html;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class GoogleSignInButton extends StatefulWidget {
  final Function(String accessToken) onSignedIn;
  const GoogleSignInButton({super.key, required this.onSignedIn});

  @override
  State<GoogleSignInButton> createState() => _GoogleSignInButtonState();
}

class _GoogleSignInButtonState extends State<GoogleSignInButton> {
  // ID del div que vamos a renderizar
  final String _viewId = 'google-signin-button';

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _initGapi();
    }
  }

  void _initGapi() {
    html.document.body!.appendHtml('''
      <div id="$_viewId"></div>
      <script src="https://apis.google.com/js/api.js"></script>
      <script>
        function renderButton() {
          gapi.signin2.render('$_viewId', {
            'scope': 'https://www.googleapis.com/auth/youtube.readonly email profile openid',
            'width': 240,
            'height': 50,
            'longtitle': true,
            'theme': 'dark',
            'onsuccess': onSuccess,
            'onfailure': onFailure
          });
        }

        function onSuccess(googleUser) {
          const token = googleUser.getAuthResponse().access_token;
          window.postMessage({type: 'gapi-token', token: token}, '*');
        }

        function onFailure(error) {
          console.error('Google Sign-In error', error);
        }

        gapi.load('auth2', function() {
          gapi.auth2.init().then(renderButton);
        });
      </script>
    ''', treeSanitizer: html.NodeTreeSanitizer.trusted);
  }

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();

    // Escuchamos el postMessage desde JS
    html.window.onMessage.listen((event) {
      if (event.data is Map && event.data['type'] == 'gapi-token') {
        widget.onSignedIn(event.data['token']);
      }
    });

    // Mostramos el div del botón dentro de Flutter
    return SizedBox(
      width: 250,
      height: 50,
      child: HtmlElementView(viewType: _viewId),
    );
  }
}
