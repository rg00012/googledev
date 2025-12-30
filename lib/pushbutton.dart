import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';

class ClockData extends ChangeNotifier
{
  DateTime _currentTime;
  late Timer _timer;

  DateTime get currentTime => _currentTime;

  ClockData(): _currentTime=DateTime.now()
  {
    _timer=Timer.periodic(const Duration(seconds:1),
    (timer) {
      _currentTime=DateTime.now();
      notifyListeners();
    });
  }


@override
void dispose()
{
  _timer.cancel();
  super.dispose();
}
}

