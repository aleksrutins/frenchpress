import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:frenchpress/database.dart';
import 'package:markdown_editable_textinput/format_markdown.dart';
import 'package:markdown_editable_textinput/markdown_text_input.dart';
import 'package:watch_it/watch_it.dart';

import '../components/recipe_section.dart';
import 'shared.dart';

class _CreateSectionView extends WatchingWidget {
  final int recipeId;
  const _CreateSectionView({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    final durationController = createOnce(() => TextEditingController());
    final descriptionController = createOnce(() => TextEditingController());
    return Scaffold(
      appBar: AppBar(
        title: Text("New Section"),
        actions: [
          IconButton(
            onPressed: () {
              di<AppDatabase>().recipeSection.insertOne(
                RecipeSectionCompanion.insert(
                  recipe: recipeId,
                  description: Value(
                    descriptionController.text == ""
                        ? null
                        : descriptionController.text,
                  ),
                  timer: Value(
                    durationController.text == ""
                        ? null
                        : double.parse(durationController.text),
                  ),
                ),
              );
              Navigator.pop(context);
            },
            icon: Icon(Icons.save),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 16.0,
          children: [
            TextField(
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              controller: durationController,
              decoration: InputDecoration(hintText: "Timer Duration"),
            ),
            MarkdownTextInput(
              (String value) {
                descriptionController.text = value;
              },
              "",
              label: "Description",
              maxLines: 10,
              actions: MarkdownType.values,
            ),
          ],
        ),
      ),
    );
  }
}

class _EditRecipeDialog extends WatchingWidget {
  final RecipeData recipe;
  const _EditRecipeDialog({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final nameController = createOnce(
      () => TextEditingController(text: recipe.name),
    );
    return AlertDialog(
      title: const Text("Edit"),
      content: TextField(
        decoration: InputDecoration(hintText: "Name"),
        controller: nameController,
      ),
      actions: [
        TextButton(
          onPressed: () {
            di<AppDatabase>().recipe.update().replace(
              recipe.copyWith(name: nameController.text),
            );
            Navigator.pop(context);
          },
          child: Text("Save"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel"),
        ),
      ],
    );
  }
}

class RecipePage extends WatchingWidget {
  final int id;
  const RecipePage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final recipe = watchStream(
      (AppDatabase db) => db.getRecipe(id).watchSingle(),
    );
    final sections = watchStream(
      (AppDatabase db) =>
          (db.recipeSection.select()..where((s) => s.recipe.equals(id)))
              .watch(),
      initialValue: [],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.data?.name ?? "Loading"),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => _EditRecipeDialog(recipe: recipe.data!),
              );
            },
            icon: Icon(Icons.edit),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => _CreateSectionView(recipeId: id),
                ),
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            ...(sections.data ?? []).map((s) => RecipeSectionView(section: s)),
          ],
        ),
      ),
    );
  }
}
