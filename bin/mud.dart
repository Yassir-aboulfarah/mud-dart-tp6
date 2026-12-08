import 'package:mud/box.dart';
import 'package:mud/exceptions.dart';
import 'package:mud/mud_storage.dart';
import 'package:mud/thing.dart';

void main(List<String> args) {
  print('Bienvenue dans le MUD en Dart!');
  final storage = MudStorage(args.isNotEmpty ? args.first : 'data/mud.json');

  try {
    final boxes = storage.load();
    if (boxes.isEmpty) {
      boxes.add(Box(capacity: 5));
    }
    for (final box in boxes) {
      print(box.actionLook());
    }

    try {
      boxes.first.actionAdd(Thing('bouclier', volume: 4));
      print('le bouclier est rangé');
    } on MudException catch (e) {
      print('Action impossible : $e');
    }

    storage.save(boxes);
  } on FormatException catch (e) {
    print('Sauvegarde illisible : ${e.message}');
  }
}
