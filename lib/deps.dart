import 'package:frenchpress/deps.config.dart';
import 'package:injectable/injectable.dart';
import 'package:get_it/get_it.dart';

final di = GetIt.instance;

@InjectableInit()
void configureDependencies() => di.init();
