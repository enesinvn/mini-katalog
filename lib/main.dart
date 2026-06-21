/// Gun 1: Uygulamanin giris noktasi.
///
/// `runApp` cagrisi ile [MiniKatalogApp] widget'i Flutter motoruna verilir.
/// Bu, "Hello World" tarzi bir baslangic noktasidir.
library;

import 'package:flutter/material.dart';

import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MiniKatalogApp());
}
