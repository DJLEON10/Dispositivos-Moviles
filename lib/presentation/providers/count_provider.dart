import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final nombre= Provider((ref) => "daniel ");
final countprovider= StateProvider<int>((ref)=> 0);
final themeprovider = StateProvider<bool>((ref)=>false);