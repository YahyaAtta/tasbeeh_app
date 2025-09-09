import 'package:flutter/material.dart';

class Tasbeeh {
  static int _counter = 0;
  static int _counter1 = 0;
  static int _counter2 = 0;
  static int _counter3 = 0;
  static String _text = "";
  static String _textButton = "بدء";
  static set setText(text) {
    _text = text;
  }

  static set setTextButton(text) {
    _textButton = text;
  }

  static String get gettextButton {
    return _textButton;
  }

  static void init() {
    if (_text == "") {
      _text = "سبحان الله";
      _textButton = "سبح";
    }
  }

  static incrementValue() {
    if (_text == "سبحان الله") {
      incrementCounter();
      if (_counter == 33) {
        _counter1 = _counter;
        _counter = 0;
        _text = "الحمد لله";
        debugPrint("$_counter1");
      }
    }
    if (_text == "الحمد لله") {
      incrementCounter();
      if (_counter == 33) {
        _counter2 = _counter;
        _counter = 0;
        _text = "الله أكبر";
        debugPrint("$_counter2");
      }
    }
    if (_text == "الله أكبر") {
      incrementCounter();
      if (_counter == 33) {
        _counter3 = _counter;
        _counter = 0;
        debugPrint("$_counter3");
      }
      if (_counter1 == 33 && _counter2 == 33 && _counter3 == 33) {
        setTextButton = "إعادة";
        setText =
            "لا إله الإ الله وحده لا شريك له الملك وله الحمد وهو على كل شئ قدير";
      }
    }
  }

  static void reset() {
    if (_textButton == "إعادة") {
      _text = "";
      _textButton = "بدء";
      _counter = 0;
      _counter1 = 0;
      _counter2 = 0;
      _counter3 = 0;
    }
  }

  static int get get1 {
    return _counter1;
  }

  static int get get2 {
    return _counter2;
  }

  static int get get3 {
    return _counter3;
  }

  static int get getCount {
    return _counter;
  }

  static String get getText {
    return _text;
  }

  static void incrementCounter() {
    _counter++;
  }
}
