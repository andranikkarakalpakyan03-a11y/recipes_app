import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/favorites_provider.dart';
import '../screens/recipe_details_screen.dart';

class RecipeCard extends StatefulWidget {
  final Recipe recipe;
  final VoidCallback? onRemove;

  const RecipeCard({super.key, required this.recipe, this.onRemove});

  @override
  State<RecipeCard> createState() => _RecipeCardState();
}

class _RecipeCardState extends State<RecipeCard> {
  bool animate = false;

  void toggleFavorite() {
    final provider = context.read<FavoritesProvider>();

    final wasFavorite = provider.isFavorite(widget.recipe.id);

    provider.toggle(widget.recipe.id);

    setState(() {
      animate = true;
    });

    Future.delayed(const Duration(milliseconds: 250), () {
      if (mounted) {
        setState(() {
          animate = false;
        });
      }
    });

    if (wasFavorite && widget.onRemove != null) {
      widget.onRemove!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Selector<FavoritesProvider, bool>(
      selector: (_, provider) => provider.isFavorite(widget.recipe.id),
      builder: (context, isFavorite, child) {
        print('🔄 Rebuild card: ${widget.recipe.name}');

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecipeDetailsScreen(id: widget.recipe.id),
              ),
            );
          },
          child: Card(
            elevation: 4,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: 'recipe-${widget.recipe.id}',
                  child: Image.network(
                    widget.recipe.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) {
                      return const ColoredBox(
                        color: Colors.orangeAccent,
                        child: Icon(Icons.restaurant, size: 55),
                      );
                    },
                  ),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black87],
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    onPressed: toggleFavorite,
                    style: IconButton.styleFrom(backgroundColor: Colors.white),
                    icon: AnimatedScale(
                      scale: animate ? 1.5 : 1.0,
                      duration: const Duration(milliseconds: 250),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.recipe.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            '⭐ ${widget.recipe.rating}',
                            style: const TextStyle(color: Colors.white),
                          ),
                          const Spacer(),
                          Text(
                            '${widget.recipe.cookTimeMinutes} min',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
