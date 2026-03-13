import 'package:rodja/src/constants/frequencies.dart';
import 'package:rodja/src/models/radio_station.dart';

class RadioService {
  Future<List<RadioStation>> getRadioRodjaStations() async {
    // In the future, this could fetch data from a web API.
    // For now, it returns a constant list after a short delay to simulate a network call.
    return Future.delayed(
      const Duration(milliseconds: 200),
      () => radioRodjaStations,
    );
  }

  Future<List<RadioStation>> getRelayStations() async {
    return Future.delayed(
      const Duration(milliseconds: 200),
      () => relayStations,
    );
  }

  Future<List<RadioStation>> getStreamingStations() async {
    return Future.delayed(
      const Duration(milliseconds: 200),
      () => streamingStations,
    );
  }
}
