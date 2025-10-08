import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'src/adaptive_login.dart';
import 'src/adaptive_playlists.dart';
import 'src/app_state.dart';
import 'src/playlist_details.dart';
import 'src/secrets.dart'; // Importa el nuevo archivo de secretos

// Scopes necesarios para leer playlists de YouTube del usuario
final scopes = [
  'https://www.googleapis.com/auth/youtube.readonly',
];

void main() {
  runApp(
    ChangeNotifierProvider<AuthedUserPlaylists>(
      create: (context) => AuthedUserPlaylists(),
      child: const PlaylistsApp(),
      ),
  );
}

class PlaylistsApp extends StatelessWidget {
  const PlaylistsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AuthedUserPlaylists>();

    return MaterialApp.router(
      routerConfig: GoRouter(
        refreshListenable: appState,
        routes: <RouteBase>[
          GoRoute(
            path: '/',
            builder: (context, state) {
              return const AdaptivePlaylists();
            },
            redirect: (context, state) {
              // Si el usuario no está logueado, lo redirige a /login
              if (!appState.isLoggedIn) {
                return '/login';
              }
              // Si ya está logueado, no hace nada.
              return null;
            },
            routes: <RouteBase>[
              GoRoute(
                path: 'login',
                builder: (context, state) {
                  return AdaptiveLogin(
                    clientId: clientId,
                    scopes: scopes,
                    loginButtonChild: const Text('Login to YouTube'),
                  );
                },
              ),
              GoRoute(
                path: 'playlist/:id',
                builder: (context, state) {
                  final title = state.uri.queryParameters['title'] ?? 'Playlist';
                  final id = state.pathParameters['id']!;
                  return PlaylistDetails(playlistId: id, playlistName: title);
                },
              ),
            ],
          ),
        ],
      ),
      title: 'Your Playlists',
      theme: FlexColorScheme.light(
        scheme: FlexScheme.red,
        useMaterial3: true,
      ).toTheme,
      darkTheme: FlexColorScheme.dark(
        scheme: FlexScheme.red,
        useMaterial3: true,
      ).toTheme,
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
    );
  }
}