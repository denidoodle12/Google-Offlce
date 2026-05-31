import 'package:flutter/material.dart';

class RegionStyle {
  final Color color;
  final String label;
  final String fullName;
  final IconData icon;

  const RegionStyle({
    required this.color,
    required this.label,
    required this.fullName,
    required this.icon,
  });
}

RegionStyle regionStyleOf(String region) {
  switch (region) {
    case 'asia-pacific':
      return const RegionStyle(
        color: Color(0xFFFF6B47),
        label: 'APAC',
        fullName: 'Asia Pacific',
        icon: Icons.public,
      );
    case 'europe':
      return const RegionStyle(
        color: Color(0xFF7C5CFC),
        label: 'EU',
        fullName: 'Europe',
        icon: Icons.castle_outlined,
      );
    case 'north-america':
      return const RegionStyle(
        color: Color(0xFF2BB673),
        label: 'NA',
        fullName: 'North America',
        icon: Icons.terrain_outlined,
      );
    case 'latin-america':
      return const RegionStyle(
        color: Color(0xFFFFB020),
        label: 'LATAM',
        fullName: 'Latin America',
        icon: Icons.wb_sunny_outlined,
      );
    case 'africa-middle-east':
      return const RegionStyle(
        color: Color(0xFFE63B7A),
        label: 'MENA',
        fullName: 'Africa & Middle East',
        icon: Icons.local_fire_department_outlined,
      );
    default:
      return const RegionStyle(
        color: Color(0xFF6B7280),
        label: 'GLOBAL',
        fullName: 'Global',
        icon: Icons.public,
      );
  }
}

String extractCountry(String address) {
  final parts = address.split(',').map((e) => e.trim()).toList();
  if (parts.isEmpty) return '';
  return parts.last;
}
