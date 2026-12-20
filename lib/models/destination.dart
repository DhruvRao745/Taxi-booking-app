import 'package:flutter/material.dart';

// Simple data model: a destination has a name, an icon, and real coordinates
// so we can calculate a real distance to it.
class Destination {
  final String label;
  final IconData icon;
  final double lat;
  final double lng;

  const Destination({
    required this.label,
    required this.icon,
    required this.lat,
    required this.lng,
  });
}

// Sample destinations around Chittorgarh, Rajasthan, with real coordinates.
const List<Destination> sampleDestinations = [
  Destination(
    label: 'Chittorgarh Fort',
    icon: Icons.castle,
    lat: 24.8887,
    lng: 74.6269,
  ),
  Destination(
    label: 'Chittaurgarh Railway Station',
    icon: Icons.train,
    lat: 24.8792,
    lng: 74.6324,
  ),
  Destination(
    label: 'Mewar University',
    icon: Icons.school,
    lat: 24.5854,
    lng: 74.3797,
  ),
  Destination(
    label: 'Bassi Wildlife Sanctuary',
    icon: Icons.park,
    lat: 24.9167,
    lng: 74.7167,
  ),
  Destination(
    label: 'Gaumukh Dam',
    icon: Icons.water,
    lat: 24.8333,
    lng: 74.6167,
  ),
];
