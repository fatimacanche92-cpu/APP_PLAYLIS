import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'playlist_details_list_view.dart';
import 'app_state.dart';

class PlaylistDetails extends StatelessWidget {
  final String playlistId;
  final String playlistName;

  const PlaylistDetails({
    super.key,
    required this.playlistId,
    required this.playlistName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(playlistName)),
      body: Consumer<AuthedUserPlaylists>(
        builder: (context, appState, _) {
          final playlistItems = appState.playlistItems(playlistId: playlistId);
          if (playlistItems.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return PlaylistDetailsListView(playlistItems: playlistItems);
        },
      ),
    );
  }
}
