import 'package:flutter/material.dart';

Scaffold layout(BuildContext context, String title, Widget child) => Scaffold(
  appBar: AppBar(
    // TRY THIS: Try changing the color here to a specific color (to
    // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
    // change color while the other colors stay the same.
    // Here we take the value from the MyHomePage object that was created by
    // the App.build method, and use it to set our appbar title.
    title: Text(title),
  ),
  body: Center(child: child),
);
