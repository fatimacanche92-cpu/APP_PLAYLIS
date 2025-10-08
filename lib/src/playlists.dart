import 'package:flutter/material.dart';
import 'package:googleapis/youtube/v3.dart';
import 'package:provider/provider.dart';

import 'adaptive_image.dart';
import 'adaptive_text.dart';
import 'app_state.dart';

typedef PlaylistsListSelected = void Function(Playlist playlist);

class Playlists extends StatelessWidget {
  const Playlists({required this.playlistSelected, super.key});

  final PlaylistsListSelected playlistSelected;

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthedUserPlaylists>(
      builder: (context, flutterDev, child) {
        final playlists = flutterDev.playlists;
        if (playlists.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return _PlaylistsListView(
          items: playlists,
          playlistSelected: playlistSelected,
        );
      },
    );
  }
}

class _PlaylistsListView extends StatelessWidget {
  const _PlaylistsListView({
    required this.items,
    required this.playlistSelected,
  });

  final List<Playlist> items;
  final PlaylistsListSelected playlistSelected;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final playlist = items[index];
        return ListTile(
          leading: AdaptiveImage.network(
            playlist.snippet!.thumbnails!.default_!.url!,
          ),
          title: AdaptiveText(playlist.snippet!.title!),
          subtitle: AdaptiveText(playlist.snippet!.description!),
          onTap: () => playlistSelected(playlist),
        );
      },
    );
  }
}