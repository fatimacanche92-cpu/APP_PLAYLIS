// ignore_for_file: avoid_web_libraries_in_flutter, undefined_prefixed_name
import 'dart:html' as html;
import 'dart:ui' as ui; // 👈 necesario para platformViewRegistry
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AdaptiveLoginGoogleSignIn {
  static Widget build({required Function(String accessToken) onSignedIn}) {
    if (!kIsWeb) return const SizedBox.shrink();

    final String viewId = 'google-signin-button';

    // Registrar el div como PlatformView
    ui.platformViewRegistry.registerViewFactory(viewId, (int viewId) {
      final container = html.DivElement();

      // Insertar el script de Google
      final script = html.ScriptElement()
        ..type = 'text/javascript'
        ..text = '''
          function renderButton() {
            gapi.signin2.render('$viewId', {
              'scope': 'https://www.googleapis.com/auth/youtube.readonly',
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
        ''';

      container.children.add(script);
      return container;
    });

    // Escuchar token enviado desde JS
    html.window.onMessage.listen((event) {
      if (event.data is Map && event.data['type'] == 'gapi-token') {
        onSignedIn(event.data['token']);
      }
    });

    return SizedBox(
      width: 250,
      height: 50,
      child: HtmlElementView(viewType: viewId),
    );
  }
}
