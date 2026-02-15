import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:frenchpress/components/recipe_card.dart';
import 'package:frenchpress/database.dart';
import 'package:frenchpress/deps.dart';
import 'package:watch_it/watch_it.dart' hide di;

import 'shared.dart';

class HomePage extends WatchingWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = createOnce(() => TextEditingController());

    final recipes = watchStream<AppDatabase, List<RecipeData>>(
      (AppDatabase db) => db.recipe.all().watch(),
      initialValue: [],
    );

    return Scaffold(
      appBar: AppBar(title: Text("Recipes")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...recipes.data!.map((r) => RecipeCard(recipe: r)),
          Card.outlined(
            child: Padding(
              padding: EdgeInsetsGeometry.all(10),
              child: Column(
                children: [
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(hintText: "Name"),
                  ),
                  FilledButton(
                    onPressed: () => {
                      di<AppDatabase>().recipe.insertOne(
                        RecipeCompanion.insert(name: nameController.text),
                      ),
                    },
                    child: Text("Create"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
