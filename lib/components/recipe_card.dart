import 'package:flutter/material.dart';
import 'package:frenchpress/database.dart';
import 'package:frenchpress/pages/recipe.dart';

class RecipeCard extends StatelessWidget {
  final RecipeData recipe;

  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      child: InkWell(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Text(recipe.name, textAlign: TextAlign.center),
        ),

        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => RecipePage(id: recipe.id)),
        ),
      ),
    );
  }
}
