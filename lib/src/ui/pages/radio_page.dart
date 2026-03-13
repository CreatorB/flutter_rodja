import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:rodja/src/models/radio_station.dart';
import 'package:rodja/src/services/native_radio_service.dart';
import 'package:rodja/src/services/radio_playback_service.dart';
import 'package:rodja/src/services/radio_service.dart';
import 'package:rodja/src/ui/widgets/station_list_tile.dart';

class RadioPage extends StatefulWidget {
  const RadioPage({super.key});

  @override
  State<RadioPage> createState() => _RadioPageState();
}

class _RadioPageState extends State<RadioPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final RadioPlaybackService _playbackService = RadioPlaybackService.instance;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Radio'),
        actions: [
          IconButton(
            tooltip: 'Stop Service',
            icon: const Icon(Icons.stop_circle_outlined),
            onPressed: () async {
              await _playbackService.stopPlayback();
              if (!context.mounted) {
                return;
              }
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Playback radio dihentikan.'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Frekuensi'),
            Tab(text: 'Streaming'),
          ],
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _FrequencyTab(
            onSwitchToStreaming: () {
              _tabController.animateTo(1);
            },
          ),
          const _StreamingTab(),
        ],
      ),
    );
  }
}

class _FrequencyTab extends StatefulWidget {
  final VoidCallback onSwitchToStreaming;

  const _FrequencyTab({required this.onSwitchToStreaming});

  @override
  State<_FrequencyTab> createState() => _FrequencyTabState();
}

class _FrequencyTabState extends State<_FrequencyTab>
    with AutomaticKeepAliveClientMixin {
  final RadioService _radioService = RadioService();
  final NativeRadioService _nativeRadioService = NativeRadioService();
  late Future<List<RadioStation>> _rodjaStationsFuture;
  late Future<List<RadioStation>> _relayStationsFuture;

  @override
  void initState() {
    super.initState();
    _rodjaStationsFuture = _radioService.getRadioRodjaStations();
    _relayStationsFuture = _radioService.getRelayStations();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SingleChildScrollView(
      key: const PageStorageKey('frequency_list'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(context, 'Radio Rodja'),
          _buildStationList(_rodjaStationsFuture),
          const Divider(height: 32),
          _buildSectionHeader(context, 'Stasiun Relay'),
          _buildStationList(_relayStationsFuture),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }

  Widget _buildStationList(Future<List<RadioStation>> future) {
    return FutureBuilder<List<RadioStation>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: CircularProgressIndicator(),
            ),
          );
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Tidak ada stasiun ditemukan.'));
        }

        final stations = snapshot.data!;
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stations.length,
          itemBuilder: (context, index) {
            final station = stations[index];
            return StationListTile(
              station: station,
              onTap: () async {
                try {
                  await _nativeRadioService.playFmRadio(station.frequency);
                } catch (e) {
                  if (context.mounted) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Radio FM Tidak Tersedia'),
                        content: Text(
                          e.toString().replaceAll('Exception: ', ''),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Batal'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              widget.onSwitchToStreaming();
                            },
                            child: const Text('Pindah ke Streaming'),
                          ),
                        ],
                      ),
                    );
                  }
                }
              },
            );
          },
        );
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class _StreamingTab extends StatefulWidget {
  const _StreamingTab();

  @override
  State<_StreamingTab> createState() => _StreamingTabState();
}

class _StreamingTabState extends State<_StreamingTab>
    with AutomaticKeepAliveClientMixin {
  final RadioService _radioService = RadioService();
  final RadioPlaybackService _playbackService = RadioPlaybackService.instance;
  late Future<List<RadioStation>> _streamingStationsFuture;

  String? _activeStreamUrl;
  PlayerState _playerState = PlayerState(false, ProcessingState.idle);
  String? _loadingStreamUrl;

  @override
  void initState() {
    super.initState();
    _streamingStationsFuture = _radioService.getStreamingStations();
    _activeStreamUrl = _playbackService.activeStreamUrl;
    _playerState = _playbackService.currentPlayerState;

    _playbackService.playerStateStream.listen((state) {
      if (!mounted) {
        return;
      }
      setState(() {
        _playerState = state;
        _activeStreamUrl = _playbackService.activeStreamUrl;

        final processingState = state.processingState;
        final isConnecting =
            processingState == ProcessingState.loading ||
            processingState == ProcessingState.buffering;

        if (!isConnecting) {
          _loadingStreamUrl = null;
        }

        if (state.processingState == ProcessingState.idle && !state.playing) {
          _activeStreamUrl = null;
        }
      });
    });
  }

  Future<void> _togglePlayback(RadioStation station) async {
    final streamUrl = station.streamUrl;
    if (streamUrl == null || streamUrl.isEmpty) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('URL streaming tidak tersedia.')),
      );
      return;
    }

    try {
      setState(() {
        _loadingStreamUrl = streamUrl;
      });

      await _playbackService.togglePlayback(station);

      if (!mounted) {
        return;
      }
      setState(() {
        _activeStreamUrl = streamUrl;
      });
    } catch (e) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Gagal memutar ${station.city} (${station.frequency}): ${e.toString().replaceAll('Exception: ', '')}',
          ),
        ),
      );
      setState(() {
        _loadingStreamUrl = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return FutureBuilder<List<RadioStation>>(
      future: _streamingStationsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Tidak ada stream tersedia.'));
        }

        final stations = snapshot.data!;
        return ListView.separated(
          key: const PageStorageKey('streaming_list'),
          itemCount: stations.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final station = stations[index];
            final isActive = _activeStreamUrl == station.streamUrl;
            final isPlaying = isActive && _playerState.playing;
            final isConnecting =
                isActive &&
                (_playerState.processingState == ProcessingState.loading ||
                    _playerState.processingState == ProcessingState.buffering);
            final isLoadingThisTile = _loadingStreamUrl == station.streamUrl;
            final showLoading = isConnecting || isLoadingThisTile;

            final statusText = showLoading
                ? 'Connecting...'
                : isPlaying
                ? 'Playing'
                : station.frequency;

            return ListTile(
              leading: CircleAvatar(
                child: showLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2.2),
                      )
                    : Icon(isPlaying ? Icons.pause : Icons.play_arrow),
              ),
              title: Text(station.city),
              subtitle: Text(statusText),
              onTap: () => _togglePlayback(station),
            );
          },
        );
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
