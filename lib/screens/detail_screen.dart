import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/api_service.dart';

class DetailScreen extends StatefulWidget {
  final String mealId;
  const DetailScreen({super.key, required this.mealId});
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Map<String, dynamic>? _meal;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    ApiService.fetchMealDetail(widget.mealId).then((m) {
      if (mounted) {
        setState(() {
        _meal = m;
        _loading = false;
      });
      }
    });
  }

  List<String> _getIngredients() {
    if (_meal == null) return [];
    List<String> list = [];
    for (int i = 1; i <= 20; i++) {
      final ing = _meal!['strIngredient$i'];
      final mea = _meal!['strMeasure$i'];
      if (ing != null && ing.toString().trim().isNotEmpty) {
        list.add('${mea?.trim() ?? ''} ${ing.trim()}'.trim());
      }
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (_loading) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator(color: scheme.primary)),
      );
    }

    if (_meal == null) {
      return const Scaffold(body: Center(child: Text('Meal not found')));
    }

    final ings = _getIngredients();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: scheme.primary,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              title: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black45,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _meal!['strMeal'] ?? '',
                  style: const TextStyle(fontSize: 13, color: Colors.white),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              background: CachedNetworkImage(
                imageUrl: _meal!['strMealThumb'] ?? '',
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(color: scheme.surfaceContainerHighest),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tags row
                  Row(
                    children: [
                      _buildChip(context, Icons.category_rounded, _meal!['strCategory'] ?? ''),
                      const SizedBox(width: 8),
                      _buildChip(context, Icons.public_rounded, _meal!['strArea'] ?? ''),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Ingredients
                  Row(
                    children: [
                      Icon(Icons.kitchen_rounded, color: scheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Ingredients',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: scheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: ings
                          .map((ing) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Row(
                                  children: [
                                    Icon(Icons.circle, size: 6, color: scheme.primary),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(ing, style: const TextStyle(fontSize: 14)),
                                    ),
                                  ],
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Instructions
                  Row(
                    children: [
                      Icon(Icons.menu_book_rounded, color: scheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Instructions',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: scheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _meal!['strInstructions'] ?? '',
                    style: const TextStyle(fontSize: 14, height: 1.8),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(BuildContext context, IconData icon, String label) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.primary.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: scheme.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: scheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}