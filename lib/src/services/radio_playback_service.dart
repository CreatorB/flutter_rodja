import 'package:just_audio/just_audio.dart';
import 'package:rodja/src/models/radio_station.dart';

class RadioPlaybackService {
  RadioPlaybackService._();

  static final RadioPlaybackService instance = RadioPlaybackService._();

  final AudioPlayer _player = AudioPlayer();

  String? _activeStreamUrl;
  String? get activeStreamUrl => _activeStreamUrl;
  bool get isPlaying => _player.playing;

  PlayerState get currentPlayerState => _player.playerState;

  Stream<PlayerState> get playerStateStream => _player.playerStateStream;

  Future<void> stopPlayback() async {
    await _player.stop();
    _activeStreamUrl = null;
  }

  Future<void> togglePlayback(RadioStation station) async {
    final streamUrl = station.streamUrl;
    if (streamUrl == null || streamUrl.isEmpty) {
      throw Exception('URL streaming tidak tersedia.');
    }

    final isCurrentStream = _activeStreamUrl == streamUrl;

    if (isCurrentStream && _player.playing) {
      await _player.pause();
      return;
    }

    if (isCurrentStream && !_player.playing) {
      await _player.play();
      return;
    }

    final source = AudioSource.uri(Uri.parse(streamUrl));

    _activeStreamUrl = streamUrl;
    await _player.setAudioSource(source);
    await _player.play();
  }
}
