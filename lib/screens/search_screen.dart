import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/api_service.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  List _results = [];
  bool _loading = false;
  bool _searched = false;

  Future<void> _search() async {
    if (_ctrl.text.trim().isEmpty) return;
    setState(() {
      _loading = true;
      _searched = true;
    });
    final meals = await ApiService.searchMeals(_ctrl.text.trim());
    if (mounted) {
      setState(() {
      _results = meals;
      _loading = false;
    });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Container(
          color: scheme.primary.withOpacity(0.05),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: TextField(
            controller: _ctrl,
            onSubmitted: (_) => _search(),
            decoration: InputDecoration(
              hintText: 'Search for a meal...',
              filled: true,
              fillColor: scheme.surface,
              prefixIcon: Icon(Icons.search_rounded, color: scheme.primary),
              suffixIcon: IconButton(
                icon: Icon(Icons.send_rounded, color: scheme.primary),
                onPressed: _search,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: scheme.outline.withOpacity(0.2)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: scheme.primary, width: 2),
              ),
            ),
          ),
        ),
        Expanded(
          child: _loading
              ? Center(child: CircularProgressIndicator(color: scheme.primary))
              : !_searched
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.ramen_dining_rounded,
                              size: 80, color: scheme.primary.withOpacity(0.3)),
                          const SizedBox(height: 16),
                          Text(
                            'Search your favourite meal',
                            style: TextStyle(
                              fontSize: 16,
                              color: scheme.onSurface.withOpacity(0.4),
                            ),
                          ),
                        ],
                      ),
                    )
                  : _results.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search_off_rounded,
                                  size: 80, color: scheme.primary.withOpacity(0.3)),
                              const SizedBox(height: 16),
                              Text(
                                'No meals found',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: scheme.onSurface.withOpacity(0.4),
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.all(16),
                          itemCount: _results.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (_, i) {
                            final m = _results[i];
                            return GestureDetector(
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailScreen(mealId: m['idMeal']),
                                ),
                              ),
                              child: Container(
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
                                    ClipRRect(
                                      borderRadius: const BorderRadius.horizontal(
                                          left: Radius.circular(16)),
                                      child: CachedNetworkImage(
                                        imageUrl: m['strMealThumb'] ?? '',
                                        width: 90,
                                        height: 90,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            m['strMeal'] ?? '',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${m['strCategory'] ?? ''} · ${m['strArea'] ?? ''}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: scheme.onSurface.withOpacity(0.5),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 14,
                                      color: scheme.primary,
                                    ),
                                    const SizedBox(width: 12),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
        ),
      ],
    );
  }
}