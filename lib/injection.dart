import 'package:get_it/get_it.dart';
import 'package:indriver_clone_flutter/injection.config.dart';
import 'package:injectable/injectable.dart';

final locator = GetIt.instance;

@InjectableInit()
Future<void> init() async => await locator.init();