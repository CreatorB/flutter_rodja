import 'package:rodja/src/constants/app_env.dart';
import 'package:rodja/src/models/radio_station.dart';
import 'package:rodja/src/models/radio_type.dart';

const List<RadioStation> radioRodjaStations = [
  RadioStation(city: 'Jabodetabek', frequency: '756', type: RadioType.am),
  RadioStation(city: 'Berau', frequency: '107.7', type: RadioType.fm),
  RadioStation(city: 'Bontang', frequency: '107.9', type: RadioType.fm),
  RadioStation(city: 'Kendari', frequency: '91.1', type: RadioType.fm),
  RadioStation(city: 'Lampung', frequency: '101.0', type: RadioType.fm),
  RadioStation(city: 'Medan', frequency: '107.8', type: RadioType.fm),
  RadioStation(city: 'Pontianak', frequency: '107.7', type: RadioType.fm),
  RadioStation(city: 'Samarinda', frequency: '89.5', type: RadioType.fm),
  RadioStation(city: 'Tanjung Pinang', frequency: '88.8', type: RadioType.fm),
];

const List<RadioStation> relayStations = [
  RadioStation(
    city: 'Cilacap - Gema Madinah',
    frequency: '88.2',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Pekanbaru - Hidayah',
    frequency: '101.6',
    type: RadioType.fm,
  ),
  RadioStation(city: 'Malang - Al-Umm', frequency: '107.8', type: RadioType.fm),
  RadioStation(
    city: 'Samarinda - Idzaatul Khair',
    frequency: '89.3',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Surabaya - Al-Iman',
    frequency: '94.6',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Tasikmalaya - Al-Madinah',
    frequency: '104.1',
    type: RadioType.fm,
  ),
  RadioStation(city: 'Salatiga - Bass', frequency: '105.9', type: RadioType.fm),
  RadioStation(city: 'Madiun - Kita', frequency: '93.0', type: RadioType.fm),
  RadioStation(
    city: 'Banyuwangi - Al-Hikmah',
    frequency: '99.7',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Semarang - Nurussunnah',
    frequency: '99.4',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Bandung - An-Najiyah',
    frequency: '105.3',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Yogyakarta - Muslim',
    frequency: '107.7',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Purwokerto - Al-Atsary',
    frequency: '107.9',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Cianjur - Al-Bayan',
    frequency: '107.8',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Aceh - Ash-Shihah',
    frequency: '88.4',
    type: RadioType.fm,
  ),
  RadioStation(city: 'Manggar - BASS', frequency: '96.5', type: RadioType.fm),
  RadioStation(
    city: 'Surabaya - Suara Al-Iman',
    frequency: '954',
    type: RadioType.am,
  ),
  RadioStation(city: 'Madiun - Mediss', frequency: '104.3', type: RadioType.fm),
  RadioStation(city: 'Sentul - RIS', frequency: '107.9', type: RadioType.fm),
  RadioStation(city: 'Cilacap - Sapa', frequency: '92.2', type: RadioType.fm),
  RadioStation(
    city: 'Blora - Al-Sunnah',
    frequency: '99.1',
    type: RadioType.fm,
  ),
  RadioStation(city: 'Cirebon - Ad-Dia', frequency: '88.5', type: RadioType.fm),
  RadioStation(city: 'Lombok - Assunah', frequency: '97.2', type: RadioType.fm),
  RadioStation(
    city: 'Makassar - Gema Al-Sunnah',
    frequency: '102.3',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Sukoharjo - Al-Ukhuwah',
    frequency: '98.8',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Tanah Grogot - Manhajul Anbiya',
    frequency: '99.9',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Balikpapan - Khairu Ummah',
    frequency: '107.7',
    type: RadioType.fm,
  ),
  RadioStation(
    city: 'Deli Serdang - Al-Hijrah',
    frequency: '101.8',
    type: RadioType.fm,
  ),
];

const List<RadioStation> streamingStations = [
  RadioStation(
    city: 'Radio Rodja Streaming',
    frequency: 'High Quality',
    type: RadioType.fm,
    streamUrl: rodjaStreamHighUrl,
  ),
  RadioStation(
    city: 'Radio Rodja Streaming',
    frequency: 'Low Quality',
    type: RadioType.fm,
    streamUrl: rodjaStreamLowUrl,
  ),
  RadioStation(
    city: 'Internasional Streaming',
    frequency: 'Internasional High',
    type: RadioType.fm,
    streamUrl: rodjaStreamIntlHighUrl,
  ),
  RadioStation(
    city: 'Internasional Streaming',
    frequency: 'Internasional Low',
    type: RadioType.fm,
    streamUrl: rodjaStreamIntlLowUrl,
  ),
];
