import 'package:hive_ce/hive_ce.dart';
import '../models/cached_game.dart';

@GenerateAdapters([AdapterSpec<CachedGame>()])
part 'hive_adapters.g.dart';