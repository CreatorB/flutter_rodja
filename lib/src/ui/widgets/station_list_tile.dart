import 'package:flutter/material.dart';
import 'package:rodja/src/models/radio_station.dart';
import 'package:rodja/src/models/radio_type.dart';

class StationListTile extends StatelessWidget {
  final RadioStation station;
  final VoidCallback? onTap;

  const StationListTile({
    super.key,
    required this.station,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: colorScheme.primaryContainer,
        child: Text(
          station.type == RadioType.am ? 'AM' : 'FM',
          style: TextStyle(
            color: colorScheme.onPrimaryContainer,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
      title: Text(station.city),
      trailing: Text(
        '${station.frequency} ${station.type.name.toUpperCase()}',
        style: TextStyle(
          color: colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
