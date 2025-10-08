import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';
import 'adaptive_image.dart';
import 'adaptive_text.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AdaptivePlaylists extends StatelessWidget {
  const AdaptivePlaylists({super.key});

  @override
  Widget build(BuildContext context) {
    final userPlaylists = context.watch<AuthedUserPlaylists>();

    if (!userPlaylists.isLoggedIn) {      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final playlists = userPlaylists.playlists;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tus Playlists'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: () async {
              // Llama al sign out del paquete de Google
              await GoogleSignIn().signOut();
              // Limpia el estado de la app
              userPlaylists.signOut();
            },
          ),
        ],
      ),
      body: playlists.isEmpty
          ? Center(
              child: Text(userPlaylists.error ?? 'No hay playlists disponibles.'),
            )
          : ListView.builder(
              itemCount: playlists.length,
              itemBuilder: (context, index) {
                final playlist = playlists[index];
                return ListTile(
                  leading: AdaptiveImage.network(
                    playlist.snippet?.thumbnails?.default_?.url ?? '',
                  ),
                  title: AdaptiveText(playlist.snippet?.title ?? 'Sin título'),
                  subtitle: AdaptiveText(
                      '${playlist.contentDetails?.itemCount ?? 0} videos'),
                  onTap: () { // Asegúrate de que el título no sea nulo
                    final encodedTitle = Uri.encodeComponent(playlist.snippet?.title ?? 'Playlist');
                    context.go('/playlist/${playlist.id}?title=$encodedTitle');
                  },
                );
              },
            ),
    );
  }
}
