import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _members = [
    {'name': 'Your Name 1', 'id': 'ID001', 'role': 'Home Screen'},
    {'name': 'Your Name 2', 'id': 'ID002', 'role': 'Search Screen'},
    {'name': 'Your Name 3', 'id': 'ID003', 'role': 'Detail Screen'},
    {'name': 'Your Name 4', 'id': 'ID004', 'role': 'Theme & API'},
  ];

  static const _colors = [
    Color(0xFFFF6B35),
    Color(0xFF4ECDC4),
    Color(0xFF45B7D1),
    Color(0xFF96CEB4),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // App header
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [scheme.primary, scheme.primary.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              const Icon(Icons.restaurant_menu_rounded,
                  size: 64, color: Colors.white),
              const SizedBox(height: 12),
              const Text(
                'MealDB App',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Powered by TheMealDB API',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Mobile App Development',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        Text(
          'Our Team',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: scheme.onSurface,
          ),
        ),
        const SizedBox(height: 14),

        ..._members.asMap().entries.map((e) {
          final i = e.key;
          final m = e.value;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: _colors[i % _colors.length].withOpacity(0.15),
                  child: Text(
                    m['name']![0],
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _colors[i % _colors.length],
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m['name']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        m['id']!,
                        style: TextStyle(
                          fontSize: 12,
                          color: scheme.onSurface.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _colors[i % _colors.length].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    m['role']!,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: _colors[i % _colors.length],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),

        const SizedBox(height: 20),
        Divider(color: scheme.outline.withOpacity(0.2)),
        const SizedBox(height: 14),

        Center(
          child: Text(
            'Deadline: 16 / 6 / 2026',
            style: TextStyle(
              fontSize: 13,
              color: scheme.onSurface.withOpacity(0.4),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: Text(
            'Built with Flutter ❤️',
            style: TextStyle(
              fontSize: 13,
              color: scheme.onSurface.withOpacity(0.4),
            ),
          ),
        ),
      ],
    );
  }
}