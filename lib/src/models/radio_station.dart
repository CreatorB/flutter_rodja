import 'package:rodja/src/models/radio_type.dart';

class RadioStation {
  final String city;
  final String frequency;
  final RadioType type;
  final String? streamUrl;

  const RadioStation({
    required this.city,
    required this.frequency,
    required this.type,
    this.streamUrl,
  });
}
