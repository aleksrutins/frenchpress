import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:frenchpress/database.dart';
import 'package:timer_widget/timer_widget.dart';
import 'package:watch_it/watch_it.dart';

class RecipeSectionView extends StatelessWidget {
  final RecipeSectionData section;
  const RecipeSectionView({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Markdown(data: section.description ?? "", shrinkWrap: true),
        if (section.timer != null)
          TimerWidget(
            builder: (context, state) => Text(
              state.isCounting
                  ? state.remainingSeconds.toString()
                  : section.timer.toString(),
            ),
            onComplete: () => SystemSound.play(SystemSoundType.alert),
            timerType: TimerType.countdown,
            buttonType: ButtonType.elevated,
            timeOutInSeconds: section.timer!.round(),
          ),
        IconButton(
          onPressed: () {
            di<AppDatabase>().recipeSection.deleteWhere(
              (s) => s.id.equals(section.id),
            );
          },
          icon: Icon(Icons.delete),
        ),
      ],
    );
  }
}
