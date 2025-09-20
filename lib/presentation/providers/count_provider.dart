import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final nombreProvider = Provider((ref) => "Juanjo");
final countProvider = StateProvider<int>((ref) => 0);
final modoOscuroProvider = StateProvider<bool>((ref) => false);