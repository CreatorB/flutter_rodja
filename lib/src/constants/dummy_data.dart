import 'package:flutter/material.dart';

class HomeMenuItem {
  final String title;
  final IconData icon;

  const HomeMenuItem({required this.title, required this.icon});
}

const List<HomeMenuItem> dummyMenuItems = [
  HomeMenuItem(title: 'Kajian', icon: Icons.school_outlined),
  HomeMenuItem(title: 'Donasi', icon: Icons.volunteer_activism_outlined),
  HomeMenuItem(title: 'Toko Rodja', icon: Icons.store_outlined),
  HomeMenuItem(title: 'Jadwal', icon: Icons.calendar_today_outlined),
  HomeMenuItem(title: 'Artikel', icon: Icons.article_outlined),
  HomeMenuItem(title: 'Interaktif', icon: Icons.phone_in_talk_outlined),
  HomeMenuItem(title: 'Rekaman', icon: Icons.mic_none),
  HomeMenuItem(title: 'Lainnya', icon: Icons.more_horiz_outlined),
];

const Map<String, String> dummyStreamingStations = {
  'Live Streaming Utama': 'Kualitas Tinggi',
  'Live Streaming Alternatif 1': 'Kualitas Sedang',
  'Live Streaming Alternatif 2': 'Kualitas Rendah (Hemat Kuota)',
  'Kajian Tematik': 'Kumpulan Kajian Pilihan',
  'Murottal Al-Quran': 'Lantunan Ayat Suci',
};

class DummyTvItem {
  final String title;
  final String subtitle;

  const DummyTvItem({
    required this.title,
    required this.subtitle,
  });
}

const List<DummyTvItem> dummyTvItems = [
  DummyTvItem(
    title: 'Live: Kajian Rutin',
    subtitle: 'Ustadz Fulan, M.A.',
  ),
  DummyTvItem(
    title: 'Rekaman: Fiqih Muamalah',
    subtitle: 'Episode 14 - Jual Beli',
  ),
  DummyTvItem(
    title: 'Rekaman: Sirah Nabawiyah',
    subtitle: 'Episode 5 - Masa Jahiliyah',
  ),
  DummyTvItem(
    title: 'Segera Tayang: Adab & Akhlak',
    subtitle: 'Ustadz Fulan, Lc.',
  ),
];
