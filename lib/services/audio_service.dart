import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _audioPlayer = AudioPlayer();

  /// Joue un fichier audio à partir d’un asset
  Future<void> playFromAssets(String assetPath) async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource(assetPath));
  }

  /// Joue un fichier audio à partir d’une URL
  Future<void> playFromUrl(String url) async {
    await _audioPlayer.stop();
    await _audioPlayer.play(UrlSource(url));
  }

  /// Met en pause la lecture
  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  /// Reprend la lecture
  Future<void> resume() async {
    await _audioPlayer.resume();
  }

  /// Arrête complètement
  Future<void> stop() async {
    await _audioPlayer.stop();
  }

  /// Libère les ressources
  void dispose() {
    _audioPlayer.dispose();
  }
}
